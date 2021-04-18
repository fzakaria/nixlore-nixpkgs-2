From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] eternity-engine: 3.42.02 -> 4.02.00
Date: Sun, 18 Apr 2021 21:33:38 +0000
Message-ID: <119829.c822065472@nixpkgs.nixlore.dev>
In-Reply-To: <119829@nixpkgs.nixlore.dev>
References: <119829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119829#issuecomment-822065472
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119829` at e19ab6f3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- eternity

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/games/eternity-engine/default.nix:26:5:
```
   |
26 |     license = lib.licenses.gpl3;
   |     ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/games/eternity-engine/default.nix:17:3:
```
   |
17 |   patchPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 119829` at 21de33aa run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- eternity
