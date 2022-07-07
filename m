From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] halide: 10.0.0 -> 14.0.0
Date: Thu, 07 Jul 2022 20:33:55 +0000
Message-ID: <180015.rc916259450@nixpkgs.nixlore.dev>
In-Reply-To: <180015.rc916230085@nixpkgs.nixlore.dev>
References: <180015@nixpkgs.nixlore.dev> <180015.rc916230085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180015#discussion_r916259450
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/halide/default.nix b/pkgs/development/compilers/halide/default.nix
> @@ -2,55 +2,38 @@
> [...]
>    buildInputs = [
>      llvmPackages.llvm
>      llvmPackages.lld
>      llvmPackages.openmp
>      llvmPackages.libclang
> -    libpng
> -    libjpeg
>      mesa

hmmm... Maybe this should be part of a wrapper then?

buildInputs are not propagated so if it is unused in the build process it should do nothing.
