From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: expose --disable-bootstrap as disableBootstrap
Date: Wed, 15 Feb 2023 06:33:58 +0000
Message-ID: <216136.rc1106706939@nixpkgs.nixlore.dev>
In-Reply-To: <216136.rc1104203395@nixpkgs.nixlore.dev>
References: <216136@nixpkgs.nixlore.dev> <216136.rc1104203395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216136#discussion_r1106706939
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -23,6 +23,7 @@
>  , langObjC
>  , langObjCpp
>  , langJit
> +, enableBootstrap ? stdenv.targetPlatform == stdenv.hostPlatform

Good point.  Fixed in c29e775359eead2d0a1fe0e2c7eacf53087d64aa.
