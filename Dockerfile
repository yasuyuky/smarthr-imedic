FROM python:3-slim

WORKDIR /app

RUN pip install --no-cache-dir uv
COPY pyproject.toml uv.lock README.md ./
COPY src/ src/
RUN uv sync --locked

COPY create_dict.py create_dict.py
ENTRYPOINT ["uv", "run", "--no-sync", "./create_dict.py"]
