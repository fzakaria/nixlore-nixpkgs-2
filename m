From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bee: 0.5.0 -> 0.5.1
Date: Thu, 25 Feb 2021 07:30:01 +0000
Message-ID: <114321.c785683467@nixpkgs.nixlore.dev>
In-Reply-To: <114321@nixpkgs.nixlore.dev>
References: <114321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114321#issuecomment-785683467
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114321` at 993b0231 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- bee-unstable <https://gist.github.com/cf89a05e71358a90213cca473b0e338c>

  1 package built:

- bee <https://gist.github.com/04768be27ecf0b4b12891e522b48eee1>

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/applications/networking/bee/bee.nix:1:24:
```
  |
1 | { version ? "release", stdenv, lib, fetchFromGitHub, buildGoModule, coreutils }:
  |                        ^
```
