From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rinutils: 0.8.0 -> 0.10.0
Date: Tue, 14 Sep 2021 10:33:27 +0000
Message-ID: <137787.c919026858@nixpkgs.nixlore.dev>
In-Reply-To: <137787@nixpkgs.nixlore.dev>
References: <137787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137787#issuecomment-919026858
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137787` at 729b4fe3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- libsForQt512.kpat <https://gist.github.com/75e3a4a98b122c69116d720b77428072>

  1 package skipped due to time constraints:

- libsForQt514.kpat

  1 package built successfully:

- libsForQt5.kpat (libsForQt515.kpat ,plasma5Packages.kpat)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 137787` at 729b4fe3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- libsForQt514.kpat <https://gist.github.com/da6f7de6ae6da8069573133bc48b703f>

  1 package skipped due to time constraints:

- libsForQt512.kpat

  3 packages built successfully:

- black-hole-solver
- libsForQt5.kpat (libsForQt515.kpat ,plasma5Packages.kpat)
- rinutils

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/rinutils/default.nix:10:3:
```
   |
10 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
