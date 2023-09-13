From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] php: add new Composer builder
Date: Wed, 13 Sep 2023 13:03:43 +0000
Message-ID: <248184.rc1324481665@nixpkgs.nixlore.dev>
In-Reply-To: <248184.patch.1173a34d151b@nixpkgs.nixlore.dev>
References: <248184@nixpkgs.nixlore.dev> <248184.patch.1173a34d151b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248184#discussion_r1324481665
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/pkgs/composer-phar.nix b/pkgs/build-support/php/pkgs/composer-phar.nix
> @@ -0,0 +1,48 @@
> [...]
> +  '';
> +
> +  meta = {
> +    changelog = "https://github.com/composer/composer/releases/tag/${finalAttrs.version}";
> +    description = "Dependency Manager for PHP, shipped from the PHAR file";
> +    homepage = "https://getcomposer.org/";
> +    license = lib.licenses.mit;
> +    maintainers = lib.teams.php.members;

This is the last example where it's not obvious to me if it existed before?
