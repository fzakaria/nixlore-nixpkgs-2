From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rivet: apply patches to fix several issues with make-plot
Date: Fri, 12 Mar 2021 10:51:55 +0000
Message-ID: <116016.rc593082832@nixpkgs.nixlore.dev>
In-Reply-To: <116016.patch.8ac9b31afbde@nixpkgs.nixlore.dev>
References: <116016@nixpkgs.nixlore.dev> <116016.patch.8ac9b31afbde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116016#discussion_r593082832
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/rivet/default.nix b/pkgs/development/libraries/physics/rivet/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchurl, fastjet, fastjet-contrib, ghostscript, gsl, hepmc, imagemagick, less, python3, rsync, texlive, yoda, which, makeWrapper }:
> +{ lib, stdenv, fetchurl, fetchpatch, fastjet, fastjet-contrib, ghostscript, gsl, hepmc, imagemagick, less, python3, rsync, texlive, yoda, which, makeWrapper }:

```suggestion
{ lib, stdenv, fetchurl, fetchpatch, fastjet, fastjet-contrib, ghostscript, hepmc, imagemagick, less, python3, rsync, texlive, yoda, which, makeWrapper }:
```
