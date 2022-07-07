From: "alexreinking" <alexreinking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] halide: 10.0.0 -> 14.0.0
Date: Thu, 07 Jul 2022 19:54:02 +0000
Message-ID: <180015.rc916232188@nixpkgs.nixlore.dev>
In-Reply-To: <180015.rc916230085@nixpkgs.nixlore.dev>
References: <180015@nixpkgs.nixlore.dev> <180015.rc916230085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180015#discussion_r916232188
X-GitHub-Login: alexreinking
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

I'm not sure why mesa is here at all? It's not a requirement to build Halide. It's probably a requirement to build apps using Halide's OpenGL Compute backend, though.
