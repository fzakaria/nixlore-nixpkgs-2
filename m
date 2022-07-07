From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] halide: 10.0.0 -> 14.0.0
Date: Thu, 07 Jul 2022 21:19:57 +0000
Message-ID: <180015.rc916289698@nixpkgs.nixlore.dev>
In-Reply-To: <180015.rc916230085@nixpkgs.nixlore.dev>
References: <180015@nixpkgs.nixlore.dev> <180015.rc916230085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180015#discussion_r916289698
X-GitHub-Login: AtilaSaraiva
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

It would be interesting to have a wrapper for halide dependent projects, but we have to think about how to best design this wrapper to fit the needs of a specific app first.

for now I will remove the mesa dependency.
