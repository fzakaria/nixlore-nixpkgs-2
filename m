From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reposurgeon: 3.44 -> 4.26
Date: Thu, 13 May 2021 17:43:51 +0000
Message-ID: <122854.c840720748@nixpkgs.nixlore.dev>
In-Reply-To: <122854@nixpkgs.nixlore.dev>
References: <122854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122854#issuecomment-840720748
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122854` at bd752b94 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- reposurgeon

  11 suggestions:

- warning: unused-argument

Unused argument: `monotone`.
Near pkgs/applications/version-management/reposurgeon/default.nix:4:21:
```
  |
4 | , mercurial ? null, monotone ? null, rcs ? null
  |                     ^
```
- warning: unused-argument

Unused argument: `cvs_fast_export`.
Near pkgs/applications/version-management/reposurgeon/default.nix:5:22:
```
  |
5 | , subversion ? null, cvs_fast_export ? null }:
  |                      ^
```
- warning: unused-argument

Unused argument: `makeWrapper`.
Near pkgs/applications/version-management/reposurgeon/default.nix:1:26:
```
  |
1 | { lib, stdenv, fetchurl, makeWrapper, buildGoModule, git
  |                          ^
```
- warning: unused-argument

Unused argument: `cvs`.
Near pkgs/applications/version-management/reposurgeon/default.nix:3:18:
```
  |
3 | , breezy ? null, cvs ? null, darcs ? null, fossil ? null
  |                  ^
```
- warning: unused-argument

Unused argument: `subversion`.
Near pkgs/applications/version-management/reposurgeon/default.nix:5:3:
```
  |
5 | , subversion ? null, cvs_fast_export ? null }:
  |   ^
```
- warning: unused-argument

Unused argument: `mercurial`.
Near pkgs/applications/version-management/reposurgeon/default.nix:4:3:
```
  |
4 | , mercurial ? null, monotone ? null, rcs ? null
  |   ^
```
- warning: unused-argument

Unused argument: `darcs`.
Near pkgs/applications/version-management/reposurgeon/default.nix:3:30:
```
  |
3 | , breezy ? null, cvs ? null, darcs ? null, fossil ? null
  |                              ^
```
- warning: unused-argument

Unused argument: `rcs`.
Near pkgs/applications/version-management/reposurgeon/default.nix:4:38:
```
  |
4 | , mercurial ? null, monotone ? null, rcs ? null
  |                                      ^
```
- warning: unused-argument

Unused argument: `breezy`.
Near pkgs/applications/version-management/reposurgeon/default.nix:3:3:
```
  |
3 | , breezy ? null, cvs ? null, darcs ? null, fossil ? null
  |   ^
```
- warning: unused-argument

Unused argument: `git`.
Near pkgs/applications/version-management/reposurgeon/default.nix:1:54:
```
  |
1 | { lib, stdenv, fetchurl, makeWrapper, buildGoModule, git
  |                                                      ^
```
- warning: unused-argument

Unused argument: `fossil`.
Near pkgs/applications/version-management/reposurgeon/default.nix:3:44:
```
  |
3 | , breezy ? null, cvs ? null, darcs ? null, fossil ? null
  |                                            ^
```
--------

Result of `nixpkgs-review pr 122854` at bd752b94 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- reposurgeon

  11 suggestions:

- warning: unused-argument

Unused argument: `breezy`.
Near pkgs/applications/version-management/reposurgeon/default.nix:3:3:
```
  |
3 | , breezy ? null, cvs ? null, darcs ? null, fossil ? null
  |   ^
```
- warning: unused-argument

Unused argument: `cvs`.
Near pkgs/applications/version-management/reposurgeon/default.nix:3:18:
```
  |
3 | , breezy ? null, cvs ? null, darcs ? null, fossil ? null
  |                  ^
```
- warning: unused-argument

Unused argument: `mercurial`.
Near pkgs/applications/version-management/reposurgeon/default.nix:4:3:
```
  |
4 | , mercurial ? null, monotone ? null, rcs ? null
  |   ^
```
- warning: unused-argument

Unused argument: `git`.
Near pkgs/applications/version-management/reposurgeon/default.nix:1:54:
```
  |
1 | { lib, stdenv, fetchurl, makeWrapper, buildGoModule, git
  |                                                      ^
```
- warning: unused-argument

Unused argument: `cvs_fast_export`.
Near pkgs/applications/version-management/reposurgeon/default.nix:5:22:
```
  |
5 | , subversion ? null, cvs_fast_export ? null }:
  |                      ^
```
- warning: unused-argument

Unused argument: `monotone`.
Near pkgs/applications/version-management/reposurgeon/default.nix:4:21:
```
  |
4 | , mercurial ? null, monotone ? null, rcs ? null
  |                     ^
```
- warning: unused-argument

Unused argument: `rcs`.
Near pkgs/applications/version-management/reposurgeon/default.nix:4:38:
```
  |
4 | , mercurial ? null, monotone ? null, rcs ? null
  |                                      ^
```
- warning: unused-argument

Unused argument: `darcs`.
Near pkgs/applications/version-management/reposurgeon/default.nix:3:30:
```
  |
3 | , breezy ? null, cvs ? null, darcs ? null, fossil ? null
  |                              ^
```
- warning: unused-argument

Unused argument: `makeWrapper`.
Near pkgs/applications/version-management/reposurgeon/default.nix:1:26:
```
  |
1 | { lib, stdenv, fetchurl, makeWrapper, buildGoModule, git
  |                          ^
```
- warning: unused-argument

Unused argument: `fossil`.
Near pkgs/applications/version-management/reposurgeon/default.nix:3:44:
```
  |
3 | , breezy ? null, cvs ? null, darcs ? null, fossil ? null
  |                                            ^
```
- warning: unused-argument

Unused argument: `subversion`.
Near pkgs/applications/version-management/reposurgeon/default.nix:5:3:
```
  |
5 | , subversion ? null, cvs_fast_export ? null }:
  |   ^
```
