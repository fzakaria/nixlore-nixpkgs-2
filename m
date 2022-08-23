From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jax: 0.3.6 -> 0.3.16
Date: Tue, 23 Aug 2022 22:33:07 +0000
Message-ID: <183051.rc953162814@nixpkgs.nixlore.dev>
In-Reply-To: <183051.rc950485549@nixpkgs.nixlore.dev>
References: <183051@nixpkgs.nixlore.dev> <183051.rc950485549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183051#discussion_r953162814
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
> @@ -29,31 +30,23 @@ buildPythonPackage rec {
> [...]
>    };
>  
> -  patches = [
> -    # See https://github.com/google/jax/issues/7944
> -    ./cache-fix.patch
> -
> -    # See https://github.com/google/jax/issues/10292
> -    (fetchpatch {

Thanks, done!
