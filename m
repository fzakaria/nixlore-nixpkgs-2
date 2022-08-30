From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmm: init at 7.7.0
Date: Tue, 30 Aug 2022 19:02:32 +0000
Message-ID: <188970.rc958832016@nixpkgs.nixlore.dev>
In-Reply-To: <188970.r1090828830@nixpkgs.nixlore.dev>
References: <188970@nixpkgs.nixlore.dev> <188970.r1090828830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188970#discussion_r958832016
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openmm/default.nix b/pkgs/development/python-modules/openmm/default.nix
> @@ -0,0 +1,87 @@
> +{ buildPythonPackage, lib, fetchFromGitHub, cmake, clang, gfortran, fftwSinglePrec
> +, doxygen, ocl-icd, opencl-headers, swig, python, cython, numpy
> +, cudatoolkit, enableCuda ? false
> +} :

```suggestion
{ buildPythonPackage
, lib
, fetchFromGitHub
, cmake
, clang
, gfortran
, fftwSinglePrec
, doxygen
, ocl-icd
, opencl-headers
, swig
, python
, cython
, numpy
, enableCuda ? false, cudatoolkit
}:
```
