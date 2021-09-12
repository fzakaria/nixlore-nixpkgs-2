From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.relatorio: 0.9.3 -> 0.10.0
Date: Sun, 12 Sep 2021 11:52:54 +0000
Message-ID: <137513.c917621009@nixpkgs.nixlore.dev>
In-Reply-To: <137513@nixpkgs.nixlore.dev>
References: <137513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137513#issuecomment-917621009
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137513` at 15fdbbe4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.trytond <https://gist.github.com/623e6180f86ca151c0fa6f61a4b17435>
- trytond <https://gist.github.com/26e937565dcf4d6395fd71dae9077306> (python39Packages.trytond)

  2 packages built successfully:

- python38Packages.relatorio
- python39Packages.relatorio

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/relatorio/default.nix:22:5:
```
   |
22 |     license = lib.licenses.gpl3;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 137513` at 15fdbbe4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.trytond <https://gist.github.com/253640f2011ee306875327622afd2f58>
- trytond <https://gist.github.com/6efc06adbaf36fab10d2411a3e64d3a8> (python39Packages.trytond)

  2 packages built successfully:

- python38Packages.relatorio
- python39Packages.relatorio

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/relatorio/default.nix:22:5:
```
   |
22 |     license = lib.licenses.gpl3;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
