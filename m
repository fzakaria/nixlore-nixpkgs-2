From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] php: add new Composer builder
Date: Wed, 13 Sep 2023 13:19:29 +0000
Message-ID: <248184.rc1324504989@nixpkgs.nixlore.dev>
In-Reply-To: <248184.rc1324481665@nixpkgs.nixlore.dev>
References: <248184@nixpkgs.nixlore.dev> <248184.rc1324481665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248184#discussion_r1324504989
X-GitHub-Login: etu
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

@drupol I think we maybe should remove the team here as well since the context has switched for this package?
