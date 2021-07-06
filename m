From: "cburstedde" <cburstedde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] petsc: refactor using mpi and p4est
Date: Tue, 06 Jul 2021 20:20:07 +0000
Message-ID: <128856.rc664852207@nixpkgs.nixlore.dev>
In-Reply-To: <128856.rc664636384@nixpkgs.nixlore.dev>
References: <128856@nixpkgs.nixlore.dev> <128856.rc664636384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128856#discussion_r664852207
X-GitHub-Login: cburstedde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/petsc/default.nix b/pkgs/development/libraries/science/math/petsc/default.nix
> @@ -1,4 +1,20 @@
> -{ lib, stdenv , darwin , fetchurl , blas , gfortran , lapack , python }:
> +{ lib
> +, stdenv
> +, fetchurl
> +, darwin
> +, gfortran
> +, python

What is preferred then, hardcoding `python3` here or leaving it at `python`, which can be overridden system wide as needed (myself favoring the latter, but I'm no python expert).
