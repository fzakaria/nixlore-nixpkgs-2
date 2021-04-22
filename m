From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] charliecloud: 0.22 -> 0.23
Date: Thu, 22 Apr 2021 07:38:42 +0000
Message-ID: <120162.c824616100@nixpkgs.nixlore.dev>
In-Reply-To: <120162@nixpkgs.nixlore.dev>
References: <120162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120162#issuecomment-824616100
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120162` at 29d94a7a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- charliecloud

  1 suggestion:

- warning: unused-argument

Unused argument: `python3Packages`.
Near pkgs/applications/virtualization/charliecloud/default.nix:1:42:
```
  |
1 | { lib, stdenv, fetchFromGitHub, python3, python3Packages, docker, autoreconfHook, coreutils, makeWrapper, gnused, gnutar, gzip, findutils, sudo, nixosTests }:
  |                                          ^
```
--------

Result of `nixpkgs-review pr 120162` at 29d94a7a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- charliecloud
