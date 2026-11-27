FROM php:8.4.28-fpm-bookworm

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        unzip \
        git \
        libzip-dev \
        libpq-dev \
    && docker-php-ext-install \
        zip \
        pdo_pgsql \
    && rm -rf /var/lib/apt/lists/*

COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

WORKDIR /app