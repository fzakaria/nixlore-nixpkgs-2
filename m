From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yuzu-{mainline,ea} && ryujinx: bump
Date: Mon, 24 May 2021 20:35:30 +0000
Message-ID: <124293.c847317157@nixpkgs.nixlore.dev>
In-Reply-To: <124293@nixpkgs.nixlore.dev>
References: <124293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124293#issuecomment-847317157
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124293` at 5b0928bd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- yuzu-ea <https://gist.github.com/a2080ec89b904a4fd0c4cd25d4d3d9f5>
- yuzu-mainline <https://gist.github.com/9ce763f2fb7c458b3a08544055f2f5c8>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 124293` at 5b0928bd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- ryujinx
- yuzu-ea
- yuzu-mainline

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchFromGitHub`.
Near pkgs/misc/emulators/yuzu/base.nix:2:16:
```
  |
2 | , stdenv, lib, fetchFromGitHub, fetchpatch, wrapQtAppsHook
  |                ^
```
