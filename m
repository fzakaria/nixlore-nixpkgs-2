From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_emacs:_make_ImageMagick_dependency_optional_in_?= =?utf-8?q?Emacs=E2=89=A527?=
Date: Sat, 31 Oct 2020 18:48:16 +0000
Message-ID: <102241.c719972724@nixpkgs.nixlore.dev>
In-Reply-To: <102241@nixpkgs.nixlore.dev>
References: <102241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102241#issuecomment-719972724
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102241` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- agdaPackages.iowa-stdlib

  1 package failed to build:

- cedille

  27 packages built:

- aerc
- afew
- agdaPackages.agda-categories
- agdaPackages.agda-prelude
- agdaPackages.cubical
- agdaPackages.functional-linear-algebra
- agdaPackages.generic
- agdaPackages.standard-library
- auctex
- cscope
- emacs (emacs27)
- emacs26
- framac
- haskellPackages.agda-unused
- lieer
- mu
- muchsync
- neomutt
- notmuch
- notmuch-addrlookup
- pydb
- python27Packages.notmuch
- python37Packages.notmuch
- python38Packages.notmuch
- recutils
- rtags
- why3

Already broken on master:
```
/private/tmp/nix-build-cedille-1.1.1.drv-0/source/src/to-string.agda:103,1-86
Could not parse the pattern synonym
cedille-options.options.mk-options _ _ _ _ ff _ _ _ ff _
Operators used in the grammar:
  None
when scope checking the declaration
  pattern ced-ops-drop-spine = cedille-options.options.mk-options _ _
                               _ _ ff _ _ _ ff _
make: *** [Makefile:136: cedille] Error 1
```
