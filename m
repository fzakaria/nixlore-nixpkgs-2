From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] crystal: 1.2 -> 1.7
Date: Sat, 22 Oct 2022 12:37:39 +0000
Message-ID: <195606.rc1002458494@nixpkgs.nixlore.dev>
In-Reply-To: <195606.patch.52c3f58bad18@nixpkgs.nixlore.dev>
References: <195606@nixpkgs.nixlore.dev> <195606.patch.52c3f58bad18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195606#discussion_r1002458494
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -163,12 +148,12 @@ let
> [...]
>          "CRYSTAL_CONFIG_VERSION=${version}"
> +        "progress=1"
>        ];
>  
>        LLVM_CONFIG = "${llvmPackages.llvm.dev}/bin/llvm-config";
>  
>        FLAGS = [
> -        "--release"

1.6.1 has a fix for this, so it can go
