From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_rocm.llvm: build on big-parallel
Date: Tue, 16 May 2023 20:17:06 +0000
Message-ID: <232279.rc1195651289@nixpkgs.nixlore.dev>
In-Reply-To: <232279.patch.0aee301acb41@nixpkgs.nixlore.dev>
References: <232279@nixpkgs.nixlore.dev> <232279.patch.0aee301acb41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232279#discussion_r1195651289
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/rocm/default.nix b/pkgs/development/compilers/llvm/rocm/default.nix
> @@ -29,6 +29,7 @@ let
>    # Stage 1
>    # Base
>    llvm = callPackage ./llvm.nix {
> +    requiredSystemFeatures = [ "big-parallel" ];

I'm guessing this is only recognized by Hydra? What exact system resources does `big-parallel` correspond to?
