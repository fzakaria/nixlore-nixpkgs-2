From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_2-dev: 2020-12-08 -> 2021-03-22
Date: Sun, 11 Apr 2021 00:53:00 +0000
Message-ID: <119088.c817225141@nixpkgs.nixlore.dev>
In-Reply-To: <119088@nixpkgs.nixlore.dev>
References: <119088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119088#issuecomment-817225141
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119088` at 4eebd55b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- go_2-dev

  4 suggestions:

- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/development/compilers/go/2-dev.nix:45:11:
```
   |
45 |     url = https://go.googlesource.com/go;
   |           ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/compilers/go/2-dev.nix:6:3:
```
  |
6 | , fetchpatch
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
- warning: unused-argument

Unused argument: `pkgs`.
Near pkgs/development/compilers/go/2-dev.nix:1:3:
```
  |
1 | { pkgs, lib, stdenv, fetchurl, fetchgit, tzdata, iana-etc, runCommand
  |   ^
```
--------

Result of `nixpkgs-review pr 119088` at 4eebd55b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- go_2-dev

  4 suggestions:

- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/development/compilers/go/2-dev.nix:1:22:
```
  |
1 | { pkgs, lib, stdenv, fetchurl, fetchgit, tzdata, iana-etc, runCommand
  |                      ^
```
- warning: unused-argument

Unused argument: `pkgs`.
Near pkgs/development/compilers/go/2-dev.nix:1:3:
```
  |
1 | { pkgs, lib, stdenv, fetchurl, fetchgit, tzdata, iana-etc, runCommand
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

Unused argument: `fetchpatch`.
Near pkgs/development/compilers/go/2-dev.nix:6:3:
```
  |
6 | , fetchpatch
  |   ^
```
