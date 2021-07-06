From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] petsc: refactor using mpi and p4est
Date: Tue, 06 Jul 2021 20:44:08 +0000
Message-ID: <128856.rc664865922@nixpkgs.nixlore.dev>
In-Reply-To: <128856.rc664636384@nixpkgs.nixlore.dev>
References: <128856@nixpkgs.nixlore.dev> <128856.rc664636384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128856#discussion_r664865922
X-GitHub-Login: SuperSandro2000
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

Python2 is EOL, should no longer be used in new packages and packages for it are no longer really  maintained. Just use python3.

> leaving it at python, which can be overridden system wide as needed (myself favoring the latter, but I'm no python expert).

I am not sure if this is something nixpkgs officially supports.
