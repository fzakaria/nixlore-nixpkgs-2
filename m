From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] foomatic-db ppd files
Date: Thu, 12 Aug 2021 08:12:29 +0000
Message-ID: <133537.c897437621@nixpkgs.nixlore.dev>
In-Reply-To: <133537@nixpkgs.nixlore.dev>
References: <133537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133537#issuecomment-897437621
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133537` at 123e9175 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- cups-drv-rastertosag-gdi
- foomatic-db-engine
- samsung-unified-linux-driver (samsung-unified-linux-driver_4_01_17)

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/misc/cups/drivers/samsung/4.01.17.nix:42:3:
```
   |
42 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 133537` at 123e9175 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built successfully:

- cups-drv-rastertosag-gdi
- cups-kyocera
- foomatic-db
- foomatic-db-engine
- foomatic-db-nonfree
- foomatic-db-ppds
- foomatic-db-ppds-withNonfree
- patch-ppd-files
- samsung-unified-linux-driver (samsung-unified-linux-driver_4_01_17)

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/misc/cups/drivers/kyocera/default.nix:33:3:
```
   |
33 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/misc/cups/drivers/samsung/4.01.17.nix:42:3:
```
   |
42 |   installPhase = ''
   |   ^
```
