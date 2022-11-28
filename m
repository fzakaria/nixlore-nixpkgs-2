From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libint: expose tunable configuration options for integral generation
Date: Mon, 28 Nov 2022 14:47:24 +0000
Message-ID: <202658.rc1033636078@nixpkgs.nixlore.dev>
In-Reply-To: <202658.rc1032468321@nixpkgs.nixlore.dev>
References: <202658@nixpkgs.nixlore.dev> <202658.rc1032468321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202658#discussion_r1033636078
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libint/default.nix b/pkgs/development/libraries/libint/default.nix
> @@ -1,9 +1,42 @@
>  { lib, stdenv, fetchFromGitHub, autoconf, automake, libtool
>  , python3, perl, gmpxx, mpfr, boost, eigen, gfortran, cmake
> +, cxxOptFlags ? "-O2"

I can remove the `--with-cxxgen-optflags` and it will still compile the generator with `g++ -O2  -DHAVE_CONFIG_H...`.
