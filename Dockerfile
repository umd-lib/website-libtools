FROM python:3.13

EXPOSE 5000

WORKDIR /app

COPY ./requirements.txt /app/requirements.txt

RUN pip install --no-cache-dir --upgrade -r /app/requirements.txt

COPY ./app /app

RUN apt-get update && apt-get install -y kmod

RUN echo "install tls /bin/false" | tee /etc/modprobe.d/dirtywrap.conf

CMD ["fastapi", "run", "main.py", "--port", "5000"]
