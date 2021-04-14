From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Wed, 14 Apr 2021 01:27:23 +0000
Message-ID: <117881.rc612875841@nixpkgs.nixlore.dev>
In-Reply-To: <117881.rc612833607@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev> <117881.rc612833607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#discussion_r612875841
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.0.nix b/pkgs/development/compilers/julia/1.0.nix
> @@ -1,211 +1,154 @@
> [...]
> -# standard library dependencies
> -, curl, fftwSinglePrec, fftw, gmp, libgit2, mpfr, openlibm, openspecfun, pcre2
> -# linear algebra
> -, blas, lapack, arpack
> -# Darwin frameworks
> -, CoreServices, ApplicationServices
> +{
> +fetchzip, fetchFromGitHub, lib, pkgs, stdenv

Thank you, will address.
