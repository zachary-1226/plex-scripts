# 1. 使用最适合当前技术栈的轻量级官方基础镜像
FROM python:3.10-slim

# 2. 全局设定工作目录为 /app
WORKDIR /app

# 3. 复制当前目录下的所有文件到容器的工作目录中（包含隐藏的 .git 文件夹）
COPY . /app

# 4. 安装 Python 依赖，并清理 pip 缓存以减小镜像体积
RUN pip install --no-cache-dir -r requirements.txt

# 5. 声明环境变量或运行参数
ENV PYTHONUNBUFFERED=1

# 6. 容器启动时默认运行主要入口文件 core_server.py
CMD ["python", "core_server.py"]
