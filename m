From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pista: init at v0.1.5
Date: Fri, 09 Apr 2021 16:54:49 +0000
Message-ID: <118914.c816817534@nixpkgs.nixlore.dev>
In-Reply-To: <118914@nixpkgs.nixlore.dev>
References: <118914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118914#issuecomment-816817534
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118914` at e8f96d47 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- pista <https://gist.github.com/3e2d5cc6fdaab543fd278da3fabfefa9>

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/tools/misc/pista/default.nix:1:3:
```
  |
1 | { stdenv, lib, rustPlatform, fetchFromGitHub, openssl, pkg-config }:
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 118914` at e8f96d47 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- pista <https://gist.github.com/87064ace03f6a490d9ae0e6cf4d93c60>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
