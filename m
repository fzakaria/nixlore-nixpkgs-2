From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apksigner: for apksigcopier, diffoscope, fdroidserver
Date: Sat, 24 Jul 2021 14:52:30 +0000
Message-ID: <131258.c886064061@nixpkgs.nixlore.dev>
In-Reply-To: <131258@nixpkgs.nixlore.dev>
References: <131258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131258#issuecomment-886064061
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131258` at 54ad34c1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- apksigcopier
- apksigner
- diffoscope
- fdroidserver

  5 suggestions:

- warning: unused-argument

Unused argument: `build-tools`.
Near pkgs/tools/misc/diffoscope/default.nix:2:58:
```
  |
2 | , abootimg, acl, apksigner, apktool, binutils-unwrapped, build-tools, bzip2, cbfstool, cdrkit, colord, colordiff, coreutils, cpio, db, diffutils, dtc
  |                                                          ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/misc/diffoscope/default.nix:22:5:
```
   |
22 |     ./ignore_links.patch
   |     ^
```
- warning: unused-argument

Unused argument: `docker`.
Near pkgs/development/tools/fdroidserver/default.nix:1:3:
```
  |
1 | { docker
  |   ^
```
- warning: unused-argument

Unused argument: `makeWrapper`.
Near pkgs/tools/misc/diffoscope/default.nix:1:38:
```
  |
1 | { lib, stdenv, fetchurl, runCommand, makeWrapper, python3Packages, docutils, help2man, installShellFiles
  |                                      ^
```
- warning: unused-argument

Unused argument: `runCommand`.
Near pkgs/tools/misc/diffoscope/default.nix:1:26:
```
  |
1 | { lib, stdenv, fetchurl, runCommand, makeWrapper, python3Packages, docutils, help2man, installShellFiles
  |                          ^
```
