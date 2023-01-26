From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.aiohttp: add missing build inputs: setuptools, wheel
Date: Thu, 26 Jan 2023 03:28:08 +0000
Message-ID: <212602.rc1087414248@nixpkgs.nixlore.dev>
In-Reply-To: <212602.patch.5a5376ac65b1@nixpkgs.nixlore.dev>
References: <212602@nixpkgs.nixlore.dev> <212602.patch.5a5376ac65b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212602#discussion_r1087414248
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix
> @@ -46,6 +48,11 @@ buildPythonPackage rec {
>        --replace "charset-normalizer >=2.0, < 3.0" "charset-normalizer >=2.0, < 4.0"
>    '';
> 
> +  nativeBuildInputs = [
> +    setuptools
> +    wheel

@FRidh Why `wheel`? It's not specified in upstream's `pyproject.toml`.
