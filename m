From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.numpyro: 0.12.1 -> 0.13.0
Date: Sat, 26 Aug 2023 05:59:10 +0000
Message-ID: <250559.rc1306343524@nixpkgs.nixlore.dev>
In-Reply-To: <250559.rc1306288906@nixpkgs.nixlore.dev>
References: <250559@nixpkgs.nixlore.dev> <250559.rc1306288906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250559#discussion_r1306343524
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpyro/default.nix b/pkgs/development/python-modules/numpyro/default.nix
> @@ -14,14 +14,14 @@
>  
>  buildPythonPackage rec {
>    pname = "numpyro";
> -  version = "0.12.1";
> +  version = "0.13.0";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.8";

FIxed :)
