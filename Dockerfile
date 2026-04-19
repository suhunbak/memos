FROM python:3.12-slim-bookworm

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt gunicorn

COPY . .

RUN mkdir -p data logs static/uploads

EXPOSE 5093

# SQLite는 단일 DB 파일이므로 worker 1, 요청은 스레드로 처리
CMD ["gunicorn", \
     "--bind", "0.0.0.0:5093", \
     "--workers", "1", \
     "--threads", "4", \
     "--timeout", "120", \
     "--access-logfile", "-", \
     "--error-logfile", "-", \
     "brain:app"]
