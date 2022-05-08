From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmerfem: make elmerfem-9.0 run properly
Date: Sun, 08 May 2022 23:56:15 +0000
Message-ID: <170792.rc867558676@nixpkgs.nixlore.dev>
In-Reply-To: <170792.patch.865d79bb5b5f@nixpkgs.nixlore.dev>
References: <170792@nixpkgs.nixlore.dev> <170792.patch.865d79bb5b5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170792#discussion_r867558676
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/elmerfem/default.nix b/pkgs/applications/science/physics/elmerfem/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchFromGitHub, cmake, git, gfortran, mpi, blas, liblapack, qt4, qwt6_qt4, pkg-config }:
> +{ lib, stdenv, fetchFromGitHub, cmake, git, gfortran, mpi, blas, liblapack, qt5, pkg-config, libGL, libGLU, opencascade, libsForQt5, vtkWithQt5}:

Either use qt5 or libForQt5.
