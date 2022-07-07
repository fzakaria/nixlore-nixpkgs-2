From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] halide: 10.0.0 -> 14.0.0
Date: Thu, 07 Jul 2022 19:51:03 +0000
Message-ID: <180015.rc916230085@nixpkgs.nixlore.dev>
In-Reply-To: <180015.patch.e53425ac5193@nixpkgs.nixlore.dev>
References: <180015@nixpkgs.nixlore.dev> <180015.patch.e53425ac5193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180015#discussion_r916230085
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

You are sure mesa does not go into nativeBuildInputs?
