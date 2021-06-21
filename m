From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdnf: 0.63.0 -> 0.63.1
Date: Mon, 21 Jun 2021 10:10:18 +0000
Message-ID: <127636.c864910632@nixpkgs.nixlore.dev>
In-Reply-To: <127636@nixpkgs.nixlore.dev>
References: <127636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127636#issuecomment-864910632
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127636` at e36a8d53 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- libdnf
- microdnf

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/tools/package-management/libdnf/default.nix:1:20:
```
  |
1 | { gcc9Stdenv, lib, stdenv, fetchFromGitHub, cmake, gettext, pkg-config, gpgme, libsolv, openssl, check
  |                    ^
```
--------

Result of `nixpkgs-review pr 127636` at e36a8d53 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- libdnf
- microdnf

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/tools/package-management/libdnf/default.nix:1:20:
```
  |
1 | { gcc9Stdenv, lib, stdenv, fetchFromGitHub, cmake, gettext, pkg-config, gpgme, libsolv, openssl, check
  |                    ^
```
