From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: 0.5.1 -> 0.6.0, refactor, +binlore
Date: Thu, 16 Sep 2021 02:10:45 +0000
Message-ID: <138080.c920519388@nixpkgs.nixlore.dev>
In-Reply-To: <138080@nixpkgs.nixlore.dev>
References: <138080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138080#issuecomment-920519388
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138080` at 24224206 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- arch-install-scripts <https://gist.github.com/8bd1a7cec7d5f2721c06926e433418ba>

  5 packages built successfully:

- bashup-events32
- bashup-events44
- dgoss
- resholve
- yallback

  1 suggestion:

- warning: unused-argument

Unused argument: `bash`.
Near pkgs/development/misc/resholve/resholve.nix:7:3:
```
  |
7 | , bash
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 138080` at 457d8cc4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- arch-install-scripts <https://gist.github.com/7740f1848ab29019cf29e72613c17e21>

  5 packages built successfully:

- bashup-events32
- bashup-events44
- dgoss
- resholve
- yallback

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 138080` at e2d9a314 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- arch-install-scripts <https://gist.github.com/cd7ae74a0029886c15c8071e0e7c9a76>

  5 packages built successfully:

- bashup-events32
- bashup-events44
- dgoss
- resholve
- yallback

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 138080` at 6cbf0da3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cargo-audit

--------

Result of `nixpkgs-review pr 138080` at 6cbf0da3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- arch-install-scripts
- bashup-events32
- bashup-events44
- dgoss
- resholve
- yallback

--------

Result of `nixpkgs-review pr 138080` at 6cbf0da3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- arch-install-scripts
- bashup-events32
- bashup-events44
- dgoss
- resholve
- yallback

--------

Result of `nixpkgs-review pr 138080` at 6cbf0da3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- arch-install-scripts
- bashup-events32
- bashup-events44
- dgoss
- resholve
- yallback

--------

Result of `nixpkgs-review pr 138080` at 6cbf0da3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- arch-install-scripts
- bashup-events32
- bashup-events44
- dgoss
- resholve
- yallback
