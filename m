From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xarray: 0.20.1 -> 0.20.2
Date: Sat, 01 Jan 2022 23:37:30 +0000
Message-ID: <152606.rc777148210@nixpkgs.nixlore.dev>
In-Reply-To: <152606.rc776604640@nixpkgs.nixlore.dev>
References: <152606@nixpkgs.nixlore.dev> <152606.rc776604640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152606#discussion_r777148210
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xarray/default.nix b/pkgs/development/python-modules/xarray/default.nix
> @@ -1,34 +1,48 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
>    pname = "xarray";
> -  version = "0.20.1";
> -  disabled = !isPy3k;
> +  version = "0.20.2";
> +  format = "setuptools";

Thanks, updated.
