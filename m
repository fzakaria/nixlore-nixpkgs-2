From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmm: init at 7.7.0
Date: Wed, 31 Aug 2022 09:43:20 +0000
Message-ID: <188970.rc959382913@nixpkgs.nixlore.dev>
In-Reply-To: <188970.rc958832016@nixpkgs.nixlore.dev>
References: <188970@nixpkgs.nixlore.dev> <188970.rc958832016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188970#discussion_r959382913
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

Well, other packages also use this format, plus it's easier to manage diffs with something like this. Speaking of formatting, AFIAK there are no standard formatters for nixpkgs. There's a `nixpkgs-fmt` tho, which I guess is more geared towards nixpkgs.
