From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minizinc: enable gecode and cbc solvers by default
Date: Thu, 01 Jun 2023 14:49:57 +0000
Message-ID: <228752.rc1213278972@nixpkgs.nixlore.dev>
In-Reply-To: <228752.rc1213059235@nixpkgs.nixlore.dev>
References: <228752@nixpkgs.nixlore.dev> <228752.rc1213059235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228752#discussion_r1213278972
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/minizinc/default.nix b/pkgs/development/tools/minizinc/default.nix
> @@ -1,9 +1,9 @@
> -{ lib, stdenv, fetchFromGitHub, cmake, flex, bison }:
> +{ lib, stdenv, fetchFromGitHub, callPackage, cmake, flex, bison, gecode, mpfr, cbc, zlib }:
>  stdenv.mkDerivation rec {

Oh, this is cool to know about, thanks!
