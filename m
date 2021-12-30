From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xarray: 0.20.1 -> 0.20.2
Date: Thu, 30 Dec 2021 07:45:57 +0000
Message-ID: <152606.rc776604640@nixpkgs.nixlore.dev>
In-Reply-To: <152606.patch.fe2dbc4647f5@nixpkgs.nixlore.dev>
References: <152606@nixpkgs.nixlore.dev> <152606.patch.fe2dbc4647f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152606#discussion_r776604640
X-GitHub-Login: FRidh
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

a pyproject.toml is there, so it should use `pyproject` and `setuptoolsBuildHook` should then be added to the native build inputs
