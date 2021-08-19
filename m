From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vaultwarden: 1.22.1 -> 1.22.2
Date: Thu, 19 Aug 2021 22:55:14 +0000
Message-ID: <134841.c902303915@nixpkgs.nixlore.dev>
In-Reply-To: <134841@nixpkgs.nixlore.dev>
References: <134841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134841#issuecomment-902303915
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134841` at e2e42dcf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- nixos-install-tools
- vaultwarden (vaultwarden-sqlite)
- vaultwarden-mysql
- vaultwarden-postgresql

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/tools/security/vaultwarden/default.nix:1:47:
```
  |
1 | { lib, stdenv, rustPlatform, fetchFromGitHub, fetchurl, nixosTests
  |                                               ^
```
--------

Result of `nixpkgs-review pr 134841` at e2e42dcf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- nixos-install-tools
- vaultwarden (vaultwarden-sqlite)
- vaultwarden-mysql
- vaultwarden-postgresql
