From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make named fenics lib
Date: Sun, 07 Feb 2021 06:17:11 +0000
Message-ID: <112262.rc571555381@nixpkgs.nixlore.dev>
In-Reply-To: <112262.patch.45492aeaf1cf@nixpkgs.nixlore.dev>
References: <112262@nixpkgs.nixlore.dev> <112262.patch.45492aeaf1cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262#discussion_r571555381
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dolfin/default.nix b/pkgs/development/libraries/dolfin/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +    python3Packages.six
> +    python3Packages.sphinx
> +    suitesparse
> +    swig
> +    python3Packages.sympy
> +    python3Packages.ufl
> +    zlib
> +  ];

```suggestion
  buildInputs = [
    boost
    eigen
    hdf5
    mpi
    blas
    lapack
    python3
    scotch
    suitesparse
    swig
    zlib
  ] ++ (with python3Packages; [
    dijitso
    ffc
    fiat
    numpy
    ply
    six
    sphinx
    sympy
    ufl
  ]);
```
