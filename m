From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/top-level: init expression for haskell-updates jobset
Date: Sun, 02 May 2021 11:40:52 +0000
Message-ID: <121407.rc624680504@nixpkgs.nixlore.dev>
In-Reply-To: <121407.patch.233682cf1e5b@nixpkgs.nixlore.dev>
References: <121407@nixpkgs.nixlore.dev> <121407.patch.233682cf1e5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121407#discussion_r624680504
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
> @@ -0,0 +1,209 @@
> +/*
> +  To debug this expression you can use `hydra-eval-jobs` from
> +  `pkgs.hydra-unstable` which prints the jobset description
> +  to `stdout`:
> +
> +  $ hydra-eval-jobs -I . pkgs/top-level/release-haskell.nix
> +*/
> +{ supportedSystems ? [ "x86_64-linux" ] }:

Shouldn't this be the same as with the other release jobs? I am thinking that at least `aarch64-linux` should be in here as well.
