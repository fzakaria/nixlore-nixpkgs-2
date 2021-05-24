From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook: 0.4.7 -> 0.4.8
Date: Mon, 24 May 2021 21:54:29 +0000
Message-ID: <124301.c847360724@nixpkgs.nixlore.dev>
In-Reply-To: <124301@nixpkgs.nixlore.dev>
References: <124301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124301#issuecomment-847360724
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124301` at 238cfab5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- hydra-unstable
- mdbook
- nix-direnv
- nix-update
- nixUnstable
- nixpkgs-review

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

Result of `nixpkgs-review pr 124301` at 238cfab5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- hydra-unstable
- mdbook
- nix-direnv
- nix-update
- nixUnstable
- nixpkgs-review

  1 suggestion:

- warning: unused-argument

Unused argument: `darwin`.
Near pkgs/tools/text/mdbook/default.nix:1:61:
```
  |
1 | { lib, stdenv, fetchFromGitHub, rustPlatform, CoreServices, darwin }:
  |                                                             ^
```
