From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] php: Update extensions and packages
Date: Thu, 03 Mar 2022 17:08:05 +0000
Message-ID: <158098.rc818872452@nixpkgs.nixlore.dev>
In-Reply-To: <158098.rc818787756@nixpkgs.nixlore.dev>
References: <158098@nixpkgs.nixlore.dev> <158098.rc818787756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158098#discussion_r818872452
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/composer/default.nix b/pkgs/development/php-packages/composer/default.nix
> @@ -1,13 +1,11 @@
> [...]
>    version = "2.2.7";
> -in
> -mkDerivation {
> -  inherit pname version;
>  
>    src = fetchurl {
> -    url = "https://getcomposer.org/download/${version}/composer.phar";
> +    url = "https://github.com/${pname}/${pname}/releases/download/${version}/composer.phar";

Yeah I think it was something to do, but @SuperSandro2000 is right, there is no need to use those placeholders in the URL.
