From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.emcee: 3.0.2 -> 3.1.0
Date: Sat, 03 Jul 2021 00:12:22 +0000
Message-ID: <129035.c873312060@nixpkgs.nixlore.dev>
In-Reply-To: <129035@nixpkgs.nixlore.dev>
References: <129035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129035#issuecomment-873312060
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129035` at a150d5f6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- python38Packages.arviz
- python38Packages.pymc3

  4 packages built successfully:

- python38Packages.emcee
- python38Packages.gpyopt
- python39Packages.emcee
- python39Packages.gpyopt

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/emcee/default.nix:40:5:
```
   |
40 |     maintainers = with maintainers; [ ];
   |     ^
```
--------

Result of `nixpkgs-review pr 129035` at a150d5f6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.emcee <https://gist.github.com/f5ec4c3ba16bee1d2ac7074d8a6d1417>
- python38Packages.gpyopt <https://gist.github.com/9fb93d2cf4223346c33f0140b926f09d>
- python39Packages.emcee <https://gist.github.com/a33da97f02265b1ef6fafcf30038b7dd>
- python39Packages.gpyopt <https://gist.github.com/e8d1017d1f618bdb39f07d81f1c88e51>

  2 packages skipped due to time constraints:

- python38Packages.arviz
- python38Packages.pymc3

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/emcee/default.nix:40:5:
```
   |
40 |     maintainers = with maintainers; [ ];
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
