From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ispc: fix darwin
Date: Fri, 16 Jun 2023 18:20:31 +0000
Message-ID: <238129.rc1232589997@nixpkgs.nixlore.dev>
In-Reply-To: <238129.patch.cfe665eb266e@nixpkgs.nixlore.dev>
References: <238129@nixpkgs.nixlore.dev> <238129.patch.cfe665eb266e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238129#discussion_r1232589997
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ispc/default.nix b/pkgs/development/compilers/ispc/default.nix
> @@ -1,5 +1,5 @@
>  { lib, stdenv, fetchFromGitHub, fetchpatch
> -, cmake, which, m4, python3, bison, flex, llvmPackages, ncurses
> +, cmake, which, m4, python3, bison, flex, llvmPackages, ncurses, xcode

Maybe https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/darwin/xcode/sdk-pkgs.nix would be enough, but it seems sort of hardcoded for iOS? 
@matthewbauer
