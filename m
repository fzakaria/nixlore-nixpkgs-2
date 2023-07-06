From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages: update many web3 packages
Date: Thu, 06 Jul 2023 10:09:12 +0000
Message-ID: <240007.rc1254227320@nixpkgs.nixlore.dev>
In-Reply-To: <240007.patch.2ad0f0d092cc@nixpkgs.nixlore.dev>
References: <240007@nixpkgs.nixlore.dev> <240007.patch.2ad0f0d092cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240007#discussion_r1254227320
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-utils/default.nix b/pkgs/development/python-modules/eth-utils/default.nix
> @@ -29,12 +30,18 @@ buildPythonPackage rec {
>    ] ++ lib.optional (!isPyPy) cytoolz
>    ++ lib.optional isPyPy toolz;
>  
> -
>    nativeCheckInputs = [
> +    mypy

Can we avoid mypy? we don't want to run linters in checks
