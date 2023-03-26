From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_16: init
Date: Sun, 26 Mar 2023 21:25:38 +0000
Message-ID: <223282.rc1148649495@nixpkgs.nixlore.dev>
In-Reply-To: <223282.patch.2c627d9c7022@nixpkgs.nixlore.dev>
References: <223282@nixpkgs.nixlore.dev> <223282.patch.2c627d9c7022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223282#discussion_r1148649495
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/16/clang/default.nix b/pkgs/development/compilers/llvm/16/clang/default.nix
> @@ -0,0 +1,128 @@
> +{ lib, stdenv, llvm_meta
> +, monorepoSrc, runCommand
> +, substituteAll, cmake, ninja, libxml2, libllvm, version, python3
> +, buildLlvmTools
> +, fixDarwinDylibNames
> +, enableManpages ? false

if it wasn't copy pasted, we should rename this to something like onlyManpages because usually this would enable the manpages in addition and not replacing the program
