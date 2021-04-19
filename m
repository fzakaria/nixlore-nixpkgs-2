From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] matrix-commander: init at unstable-2021-04-18
Date: Mon, 19 Apr 2021 20:40:53 +0000
Message-ID: <119895.c822770567@nixpkgs.nixlore.dev>
In-Reply-To: <119895@nixpkgs.nixlore.dev>
References: <119895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119895#issuecomment-822770567
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119895` at c26e0eda run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- matrix-commander

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/instant-messengers/matrix-commander/default.nix:23:3:
```
   |
23 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/instant-messengers/matrix-commander/default.nix:32:5:
```
   |
32 |     license = lib.licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 119895` at c26e0eda run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- matrix-commander

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/instant-messengers/matrix-commander/default.nix:32:5:
```
   |
32 |     license = lib.licenses.gpl3;
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/instant-messengers/matrix-commander/default.nix:23:3:
```
   |
23 |   installPhase = ''
   |   ^
```
