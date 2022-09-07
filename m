From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmm: init at 7.7.0
Date: Wed, 07 Sep 2022 11:24:16 +0000
Message-ID: <188970.rc964724043@nixpkgs.nixlore.dev>
In-Reply-To: <188970.rc962359482@nixpkgs.nixlore.dev>
References: <188970@nixpkgs.nixlore.dev> <188970.rc962359482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188970#discussion_r964724043
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openmm/default.nix b/pkgs/development/python-modules/openmm/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +, opencl-headers
> +, swig
> +, cython
> +, numpy
> +, cudatoolkit
> +, clang
> +, enableClang ? true
> +, enableCuda ? false

OpenMM and its C++, C and Fortran bindings now live in all-packages. Flags to control whether to enable CUDA (false by default), OpenCL (false by default), CLang (true by default) and Python bindings are set. The defaults are reasonable IMHO and pass all tests.
