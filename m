From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpmd: Fix meta.broken
Date: Sun, 07 Nov 2021 20:53:20 +0000
Message-ID: <144997.rc744314896@nixpkgs.nixlore.dev>
In-Reply-To: <144997.rc744312013@nixpkgs.nixlore.dev>
References: <144997@nixpkgs.nixlore.dev> <144997.rc744312013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144997#discussion_r744314896
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/phpmd/default.nix b/pkgs/development/php-packages/phpmd/default.nix
> @@ -27,6 +27,6 @@ mkDerivation {
>      license = licenses.bsd3;
>      homepage = "https://phpmd.org/";
>      maintainers = teams.php.members;
> -    broken = versionAtLeast php.version "7.4";
> +    broken = !versionAtLeast php.version "7.4";

How did I miss that? Changed. Thanks.
