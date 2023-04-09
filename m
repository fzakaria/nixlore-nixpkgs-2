From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Sun, 09 Apr 2023 17:48:43 +0000
Message-ID: <225401.rc1161319683@nixpkgs.nixlore.dev>
In-Reply-To: <225401@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1161319683
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/build-php.nix b/pkgs/build-support/php/build-php.nix
> @@ -0,0 +1,93 @@
> [...]
> +    in
> +      ''
> +      runHook preBuild
> +
> +      set -x
> +
> +      COMPOSER_HOME=${composerHome} \
> +      COMPOSER_VENDOR_DIR=vendor \

This is the default value https://getcomposer.org/doc/03-cli.md#composer-vendor-dir
