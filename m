From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sage dependency updates
Date: Sun, 07 Mar 2021 14:49:13 +0000
Message-ID: <114881.rc589041003@nixpkgs.nixlore.dev>
In-Reply-To: <114881.patch.d508147edc60@nixpkgs.nixlore.dev>
References: <114881@nixpkgs.nixlore.dev> <114881.patch.d508147edc60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114881#discussion_r589041003
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/giac/default.nix b/pkgs/applications/science/math/giac/default.nix
> @@ -1,34 +1,47 @@
>  { stdenv, lib, fetchurl, fetchpatch, texlive, bison, flex, lapack, blas
>  , gmp, mpfr, pari, ntl, gsl, mpfi, ecm, glpk, nauty
>  , readline, gettext, libpng, libao, gfortran, perl
> -, enableGUI ? false, libGL ? null, libGLU ? null, xorg ? null, fltk ? null
> +, enableGUI ? false, enableMicroPy ? false, python3 ? null
> +, libGL ? null, libGLU ? null, xorg ? null, fltk ? null

```suggestion
, enableGUI ? false, enableMicroPy ? false, python3
, libGL, libGLU, xorg, fltk
```
