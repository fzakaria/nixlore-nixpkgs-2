From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gromacs: 2020.4 -> 2021.3, cuda, mpi cleanups, performance tunings
Date: Thu, 28 Oct 2021 14:44:34 +0000
Message-ID: <143361.rc738468016@nixpkgs.nixlore.dev>
In-Reply-To: <143361.patch.e4d824f4e323@nixpkgs.nixlore.dev>
References: <143361@nixpkgs.nixlore.dev> <143361.patch.e4d824f4e323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143361#discussion_r738468016
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/molecular-dynamics/gromacs/default.nix b/pkgs/applications/science/molecular-dynamics/gromacs/default.nix
> @@ -1,13 +1,8 @@
> [...]
> -, mpiEnabled ? false
> -, mpi
> -, cpuAcceleration ? null
> +{ lib, stdenv, fetchurl, cmake, hwloc, fftw, perl, blas, lapack, mpi, cudatoolkit,
> +  singlePrec ? true,
> +  enableMpi ? false,
> +  enableCuda ? false,
> +  cpuAcceleration ? null

```suggestion
{ lib, stdenv, fetchurl, cmake, hwloc, fftw, perl, blas, lapack, mpi, cudatoolkit
, singlePrec ? true
, enableMpi ? false
, enableCuda ? false
, cpuAcceleration ? null
```

this is the canonical formatting
