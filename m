From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdnf: 0.61.1 -> 0.62.0
Date: Tue, 04 May 2021 22:34:09 +0000
Message-ID: <121747.c832292014@nixpkgs.nixlore.dev>
In-Reply-To: <121747@nixpkgs.nixlore.dev>
References: <121747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121747#issuecomment-832292014
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121747` at f4491b28 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 121747` at f4491b28 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
