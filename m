From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rivet: apply patches to fix several issues with make-plot
Date: Fri, 12 Mar 2021 03:04:50 +0000
Message-ID: <116016.c797202003@nixpkgs.nixlore.dev>
In-Reply-To: <116016@nixpkgs.nixlore.dev>
References: <116016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116016#issuecomment-797202003
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116016` at 9684f2b5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- herwig
- sherpa

  3 packages built successfully:

- rivet <https://gist.github.com/3a138fef6fae07fb067e31062d251fe9> (python38Packages.rivet)
- python39Packages.rivet <https://gist.github.com/80293420ac80f1e621bfa869e61cd395>
- thepeg <https://gist.github.com/6039f09c5d7cd9932ba81128f0ba0cbe>

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/physics/rivet/default.nix:13:5:
```
   |
13 |     ./darwin.patch # configure relies on impure sw_vers to -Dunix
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/physics/rivet/default.nix:101:5:
```
    |
101 |     license     = licenses.gpl3;
    |     ^
```
- warning: unused-argument

Unused argument: `gsl`.
Near pkgs/development/libraries/physics/rivet/default.nix:1:77:
```
  |
1 | { lib, stdenv, fetchurl, fetchpatch, fastjet, fastjet-contrib, ghostscript, gsl, hepmc, imagemagick, less, python3, rsync, texlive, yoda, which, makeWrapper }:
  |                                                                             ^
```
--------

Result of `nixpkgs-review pr 116016` at 9684f2b5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- herwig

  1 package skipped due to time constraints:

- sherpa

  3 packages built successfully:

- rivet <https://gist.github.com/498d52a59fb75dd69baeaa345680182f> (python38Packages.rivet)
- python39Packages.rivet <https://gist.github.com/f4a3a92538804183f039e81393cccf4b>
- thepeg <https://gist.github.com/49e85daca1ebf01e2f8e0446e5d267ed>

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/physics/rivet/default.nix:13:5:
```
   |
13 |     ./darwin.patch # configure relies on impure sw_vers to -Dunix
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/physics/rivet/default.nix:101:5:
```
    |
101 |     license     = licenses.gpl3;
    |     ^
```
- warning: unused-argument

Unused argument: `gsl`.
Near pkgs/development/libraries/physics/rivet/default.nix:1:77:
```
  |
1 | { lib, stdenv, fetchurl, fetchpatch, fastjet, fastjet-contrib, ghostscript, gsl, hepmc, imagemagick, less, python3, rsync, texlive, yoda, which, makeWrapper }:
  |                                                                             ^
```
