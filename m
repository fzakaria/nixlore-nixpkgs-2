From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cairocffi: 1.5.1 -> 1.6.1
Date: Sat, 12 Aug 2023 04:31:20 +0000
Message-ID: <247249.rc1292060199@nixpkgs.nixlore.dev>
In-Reply-To: <247249.patch.2311ba8e9117@nixpkgs.nixlore.dev>
References: <247249@nixpkgs.nixlore.dev> <247249.patch.2311ba8e9117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247249#discussion_r1292060199
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cairocffi/default.nix b/pkgs/development/python-modules/cairocffi/default.nix
> @@ -45,11 +45,10 @@ buildPythonPackage rec {
>    ];
>  
>    nativeBuildInputs = [
> +    flit-core
>      setuptools

Can you check if `setuptools` can be removed (from here and from the argument list at the top of the file)?
