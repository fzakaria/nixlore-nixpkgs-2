From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Sun, 09 Apr 2023 18:21:49 +0000
Message-ID: <225401.rc1161323344@nixpkgs.nixlore.dev>
In-Reply-To: <225401.rc1161320217@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev> <225401.rc1161320217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1161323344
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/build-php.nix b/pkgs/build-support/php/build-php.nix
> @@ -0,0 +1,93 @@
> [...]
> +
> +      COMPOSER_HOME=${composerHome} \
> +      COMPOSER_VENDOR_DIR=vendor \
> +      composer install \
> +        --no-cache \
> +        --no-dev \
> +        --no-interaction \
> +        --no-scripts \

This is something I have to update and make an option for it.
