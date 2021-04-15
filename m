From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages*: fix paths to libcxx-0001-musl-hacks.patch
Date: Thu, 15 Apr 2021 10:47:31 +0000
Message-ID: <119527.rc613963254@nixpkgs.nixlore.dev>
In-Reply-To: <119527.rc613960570@nixpkgs.nixlore.dev>
References: <119527@nixpkgs.nixlore.dev> <119527.rc613960570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119527#discussion_r613963254
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/5/libc++abi/.tmpW2Sqja b/pkgs/development/compilers/llvm/5/libc++abi/.tmpW2Sqja
> @@ -0,0 +1,19 @@
> +{ lib, stdenv, cmake, fetch, libcxx, libunwind, llvm, version }:

Oops!
