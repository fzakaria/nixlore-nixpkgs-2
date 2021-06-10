From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsForQt5.qtstyleplugin-kvantum: 0.11.2 -> 0.20.0
Date: Thu, 10 Jun 2021 14:26:32 +0000
Message-ID: <126476.c858669507@nixpkgs.nixlore.dev>
In-Reply-To: <126476@nixpkgs.nixlore.dev>
References: <126476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126476#issuecomment-858669507
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126476` at 36d4744e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- libsForQt512.qtstyleplugin-kvantum <https://gist.github.com/09d3f0c9e74443c1695a5a0aed698c95>

  2 packages built successfully:

- libsForQt5.qtstyleplugin-kvantum (libsForQt515.qtstyleplugin-kvantum ,plasma5Packages.qtstyleplugin-kvantum)
- libsForQt514.qtstyleplugin-kvantum

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 126476` at 36d4744e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- libsForQt512.qtstyleplugin-kvantum <https://gist.github.com/c4c12e126533c2c0f0262e352a80a404>

  2 packages built successfully:

- libsForQt5.qtstyleplugin-kvantum (libsForQt515.qtstyleplugin-kvantum ,plasma5Packages.qtstyleplugin-kvantum)
- libsForQt514.qtstyleplugin-kvantum

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/qtstyleplugin-kvantum/default.nix:34:5:
```
   |
34 |     license = licenses.gpl3;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
