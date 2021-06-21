From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.dask: 2021.03.0 -> 2021.06.1
Date: Mon, 21 Jun 2021 08:52:58 +0000
Message-ID: <127601.rc655193624@nixpkgs.nixlore.dev>
In-Reply-To: <127601.patch.bd4130d69313@nixpkgs.nixlore.dev>
References: <127601@nixpkgs.nixlore.dev> <127601.patch.bd4130d69313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127601#discussion_r655193624
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask/default.nix b/pkgs/development/python-modules/dask/default.nix
> @@ -54,16 +54,6 @@ buildPythonPackage rec {
>  
>    dontUseSetuptoolsCheck = true;
>  
> -  patches = [
> -    # dask dataframe cannot be imported in sandboxed builds
> -    # See https://github.com/dask/dask/pull/7601
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
