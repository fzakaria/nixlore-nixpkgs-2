From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: adapt to renamed native-comp variables
Date: Thu, 06 May 2021 21:15:44 +0000
Message-ID: <121954.c833872391@nixpkgs.nixlore.dev>
In-Reply-To: <121954@nixpkgs.nixlore.dev>
References: <121954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121954#issuecomment-833872391
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121954` at 67bbabc0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- agdaPackages.iowa-stdlib
- idutils

  1 package failed to build:

- gcl_2_6_13_pre <https://gist.github.com/f4b91f24620ab43e2c1d86bece9b1f7f>

  12 packages skipped due to time constraints:

- agda (agdaPackages.agda)
- agdaPackages.agda-categories
- agdaPackages.agda-prelude
- agdaPackages.cubical
- agdaPackages.functional-linear-algebra
- agdaPackages.generic
- agdaPackages.standard-library
- cask
- cedille
- meli
- ...

  28 packages built successfully:

- aerc
- afew
- alot (python38Packages.alot)
- astroid
- auctex
- cflow
- cscope
- emacs (emacs27)
- emacs-nox (emacs27-nox)
- framac
- gcl
- haskellPackages.notmuch
- i3status-rust
- lieer
- mu
- muchsync
- neomutt
- notmuch
- notmuch-addrlookup
- pydb
- python38Packages.notmuch
- python38Packages.notmuch2
- python39Packages.alot
- python39Packages.notmuch
- python39Packages.notmuch2
- recutils
- rtags
- why3

  17 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/pwd' doesn't match anything in file './leim/Makefile.in'
Near pkgs/applications/editors/emacs/generic.nix:198:0:
```
    |
198 |     description = "The extensible, customizable GNU text editor";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/pwd' doesn't match anything in file './admin/unidata/Makefile.in'
Near pkgs/applications/editors/emacs/generic.nix:198:0:
```
    |
198 |     description = "The extensible, customizable GNU text editor";
    | ^
```
- warning: unused-argument

Unused argument: `targetPlatform`.
Near pkgs/applications/editors/emacs/generic.nix:15:14:
```
   |
15 | , libgccjit, targetPlatform, makeWrapper # native-comp params
   |              ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/pwd' doesn't match anything in file './admin/charsets/Makefile.in'
Near pkgs/applications/editors/emacs/generic.nix:198:0:
```
    |
198 |     description = "The extensible, customizable GNU text editor";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/pwd' doesn't match anything in file './lib/Makefile.in'
Near pkgs/applications/editors/emacs/generic.nix:198:0:
```
    |
198 |     description = "The extensible, customizable GNU text editor";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/pwd' doesn't match anything in file './lisp/Makefile.in'
Near pkgs/applications/editors/emacs/generic.nix:198:0:
```
    |
198 |     description = "The extensible, customizable GNU text editor";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/pwd' doesn't match anything in file './test/Makefile.in'
Near pkgs/applications/editors/emacs/generic.nix:198:0:
```
    |
198 |     description = "The extensible, customizable GNU text editor";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/pwd' doesn't match anything in file './oldXMenu/Makefile.in'
Near pkgs/applications/editors/emacs/generic.nix:198:0:
```
    |
198 |     description = "The extensible, customizable GNU text editor";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/pwd' doesn't match anything in file './src/Makefile.in'
Near pkgs/applications/editors/emacs/generic.nix:198:0:
```
    |
198 |     description = "The extensible, customizable GNU text editor";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/pwd' doesn't match anything in file './doc/misc/Makefile.in'
Near pkgs/applications/editors/emacs/generic.nix:198:0:
```
    |
198 |     description = "The extensible, customizable GNU text editor";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/pwd' doesn't match anything in file './doc/lispintro/Makefile.in'
Near pkgs/applications/editors/emacs/generic.nix:198:0:
```
    |
198 |     description = "The extensible, customizable GNU text editor";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/pwd' doesn't match anything in file './admin/grammars/Makefile.in'
Near pkgs/applications/editors/emacs/generic.nix:198:0:
```
    |
198 |     description = "The extensible, customizable GNU text editor";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/pwd' doesn't match anything in file './doc/lispref/Makefile.in'
Near pkgs/applications/editors/emacs/generic.nix:198:0:
```
    |
198 |     description = "The extensible, customizable GNU text editor";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/pwd' doesn't match anything in file './msdos/autogen/Makefile.in'
Near pkgs/applications/editors/emacs/generic.nix:198:0:
```
    |
198 |     description = "The extensible, customizable GNU text editor";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/pwd' doesn't match anything in file './doc/emacs/Makefile.in'
Near pkgs/applications/editors/emacs/generic.nix:198:0:
```
    |
198 |     description = "The extensible, customizable GNU text editor";
    | ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/editors/emacs/generic.nix:9:26:
```
  |
9 | { stdenv, lib, fetchurl, fetchpatch, ncurses, xlibsWrapper, libXaw, libXpm
  |                          ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/pwd' doesn't match anything in file './lwlib/Makefile.in'
Near pkgs/applications/editors/emacs/generic.nix:198:0:
```
    |
198 |     description = "The extensible, customizable GNU text editor";
    | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
