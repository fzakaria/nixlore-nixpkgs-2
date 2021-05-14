From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_2-dev: Update to April 13th commit
Date: Fri, 14 May 2021 01:22:23 +0000
Message-ID: <122925.c840932798@nixpkgs.nixlore.dev>
In-Reply-To: <122925@nixpkgs.nixlore.dev>
References: <122925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122925#issuecomment-840932798
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122925` at 3d03faeb run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- go_2-dev

  4 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/compilers/go/2-dev.nix:6:3:
```
  |
6 | , fetchpatch
  |   ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/development/compilers/go/2-dev.nix:45:11:
```
   |
45 |     url = https://go.googlesource.com/go;
   |           ^
```
- warning: unused-argument

Unused argument: `pkgs`.
Near pkgs/development/compilers/go/2-dev.nix:1:3:
```
  |
1 | { pkgs, lib, stdenv, fetchurl, fetchgit, tzdata, iana-etc, runCommand
  |   ^
```
- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/development/compilers/go/2-dev.nix:1:22:
```
  |
1 | { pkgs, lib, stdenv, fetchurl, fetchgit, tzdata, iana-etc, runCommand
  |                      ^
```
--------

Result of `nixpkgs-review pr 122925` at 3d03faeb run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- go_2-dev

  4 suggestions:

- warning: unused-argument

Unused argument: `pkgs`.
Near pkgs/development/compilers/go/2-dev.nix:1:3:
```
  |
1 | { pkgs, lib, stdenv, fetchurl, fetchgit, tzdata, iana-etc, runCommand
  |   ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/compilers/go/2-dev.nix:6:3:
```
  |
6 | , fetchpatch
  |   ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/development/compilers/go/2-dev.nix:45:11:
```
   |
45 |     url = https://go.googlesource.com/go;
   |           ^
```
- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/development/compilers/go/2-dev.nix:1:22:
```
  |
1 | { pkgs, lib, stdenv, fetchurl, fetchgit, tzdata, iana-etc, runCommand
  |                      ^
```
