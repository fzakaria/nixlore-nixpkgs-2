From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Erigon 2021-08-04
Date: Tue, 24 Aug 2021 09:51:26 +0000
Message-ID: <135524.c904494970@nixpkgs.nixlore.dev>
In-Reply-To: <135524@nixpkgs.nixlore.dev>
References: <135524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135524#issuecomment-904494970
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135524` at 2952fd01 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- erigon <https://gist.github.com/b4335ca7080ffca86d446ac4dab685f1>

  1 package built successfully:

- nixos-install-tools

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/applications/blockchains/erigon.nix:1:3:
```
  |
1 | { stdenv, lib, buildGoModule, fetchFromGitHub }:
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 135524` at f1dea7ed run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- erigon
- nixos-install-tools
