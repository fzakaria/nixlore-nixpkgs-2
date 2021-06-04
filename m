From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cinnamon bulky
Date: Fri, 04 Jun 2021 07:42:06 +0000
Message-ID: <125619.c854448529@nixpkgs.nixlore.dev>
In-Reply-To: <125619@nixpkgs.nixlore.dev>
References: <125619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125619#issuecomment-854448529
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125619` at 62e0b078 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- cinnamon.bulky
- common-licenses

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/misc/common-licenses/default.nix:15:3:
```
   |
15 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 125619` at 62e0b078 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- cinnamon.bulky
- cinnamon.cinnamon-gsettings-overrides
- common-licenses

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/misc/common-licenses/default.nix:15:3:
```
   |
15 |   installPhase = ''
   |   ^
```
