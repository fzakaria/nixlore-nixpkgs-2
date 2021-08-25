From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-ls: 0.20.1 -> 0.21.0
Date: Wed, 25 Aug 2021 05:34:37 +0000
Message-ID: <135531.c905197104@nixpkgs.nixlore.dev>
In-Reply-To: <135531@nixpkgs.nixlore.dev>
References: <135531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135531#issuecomment-905197104
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135531` at 5e053d9d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- terraform-ls

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/tools/misc/terraform-ls/default.nix:1:40:
```
  |
1 | { lib, buildGoModule, fetchFromGitHub, stdenv }:
  |                                        ^
```
--------

Result of `nixpkgs-review pr 135531` at 5e053d9d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- terraform-ls
- vscode-extensions.hashicorp.terraform

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/tools/misc/terraform-ls/default.nix:1:40:
```
  |
1 | { lib, buildGoModule, fetchFromGitHub, stdenv }:
  |                                        ^
```
