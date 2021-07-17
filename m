From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skk-dicts: deprecate phases
Date: Sat, 17 Jul 2021 21:10:12 +0000
Message-ID: <130491.c881960309@nixpkgs.nixlore.dev>
In-Reply-To: <130491@nixpkgs.nixlore.dev>
References: <130491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130491#issuecomment-881960309
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130491` at b1121749 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built successfully:

- cmigemo
- fcitx-engines.skk
- ibus-engines.kkc
- libskk
- python38Packages.cmigemo
- python38Packages.percol
- python39Packages.cmigemo
- python39Packages.percol
- skk-dicts

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/inputmethods/skk/skk-dicts/default.nix:38:3:
```
   |
38 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 130491` at b1121749 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built successfully:

- cmigemo
- fcitx-engines.skk
- ibus-engines.kkc
- libskk
- python38Packages.cmigemo
- python38Packages.percol
- python39Packages.cmigemo
- python39Packages.percol
- skk-dicts

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/inputmethods/skk/skk-dicts/default.nix:38:3:
```
   |
38 |   installPhase = ''
   |   ^
```
