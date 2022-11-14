From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] crystal: 1.2 -> 1.7
Date: Mon, 14 Nov 2022 04:28:26 +0000
Message-ID: <195606.rc1021064369@nixpkgs.nixlore.dev>
In-Reply-To: <195606.patch.52c3f58bad18@nixpkgs.nixlore.dev>
References: <195606@nixpkgs.nixlore.dev> <195606.patch.52c3f58bad18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195606#discussion_r1021064369
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -163,12 +179,13 @@ let
> [...]
> +        "release=1"
> +        "progress=1"
>        ];
>  
>        LLVM_CONFIG = "${llvmPackages.llvm.dev}/bin/llvm-config";
>  
>        FLAGS = [
> -        "--release"

I guess we no longer need to do this as you're patching the versions that do not support it.

Otherwise good to. Once this is reinstated I'll squash and merge.

Thanks a ton @GeopJr !!!
