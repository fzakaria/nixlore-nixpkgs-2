From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stockfish: 12 -> 13
Date: Sat, 05 Jun 2021 19:45:56 +0000
Message-ID: <125837.c855286931@nixpkgs.nixlore.dev>
In-Reply-To: <125837@nixpkgs.nixlore.dev>
References: <125837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125837#issuecomment-855286931
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125837` at 68f8c1fc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- stockfish
- uchess

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/games/stockfish/default.nix:60:5:
```
   |
60 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 125837` at 68f8c1fc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- stockfish
- uchess

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/games/stockfish/default.nix:60:5:
```
   |
60 |     license = licenses.gpl2;
   |     ^
```
