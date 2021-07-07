From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook: 0.4.9 -> 0.4.10
Date: Wed, 07 Jul 2021 10:01:38 +0000
Message-ID: <129517.c875469794@nixpkgs.nixlore.dev>
In-Reply-To: <129517@nixpkgs.nixlore.dev>
References: <129517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129517#issuecomment-875469794
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129517` at 50a10986 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages skipped due to time constraints:

- hydra-unstable
- nix-update
- nixUnstable
- nixpkgs-review

  1 package built successfully:

- mdbook

  1 suggestion:

- warning: unused-argument

Unused argument: `darwin`.
Near pkgs/tools/text/mdbook/default.nix:1:61:
```
  |
1 | { lib, stdenv, fetchFromGitHub, rustPlatform, CoreServices, darwin }:
  |                                                             ^
```
--------

Result of `nixpkgs-review pr 129517` at 50a10986 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages skipped due to time constraints:

- hydra-unstable
- nix-update
- nixUnstable
- nixpkgs-review

  1 package built successfully:

- mdbook

  1 suggestion:

- warning: unused-argument

Unused argument: `darwin`.
Near pkgs/tools/text/mdbook/default.nix:1:61:
```
  |
1 | { lib, stdenv, fetchFromGitHub, rustPlatform, CoreServices, darwin }:
  |                                                             ^
```
