From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages: update many web3 packages
Date: Thu, 06 Jul 2023 11:06:19 +0000
Message-ID: <240007.rc1254284126@nixpkgs.nixlore.dev>
In-Reply-To: <240007.rc1254227320@nixpkgs.nixlore.dev>
References: <240007@nixpkgs.nixlore.dev> <240007.rc1254227320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240007#discussion_r1254284126
X-GitHub-Login: hellwolf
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

done
