From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cgoban: init at 3.5.23
Date: Thu, 15 Jul 2021 15:39:30 +0000
Message-ID: <130285.c880800752@nixpkgs.nixlore.dev>
In-Reply-To: <130285@nixpkgs.nixlore.dev>
References: <130285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130285#issuecomment-880800752
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130285` at 868e9c40 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cgoban

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/games/cgoban/default.nix:36:3:
```
   |
36 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 130285` at 868e9c40 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cgoban

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/games/cgoban/default.nix:36:3:
```
   |
36 |   installPhase = ''
   |   ^
```
