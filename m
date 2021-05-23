From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterlockscreen: 3.1.0 -> 3.1.1
Date: Sun, 23 May 2021 07:24:42 +0000
Message-ID: <124108.c846517523@nixpkgs.nixlore.dev>
In-Reply-To: <124108@nixpkgs.nixlore.dev>
References: <124108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124108#issuecomment-846517523
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124108` at c6e74ad4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- betterlockscreen

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/misc/screensavers/betterlockscreen/default.nix:19:3:
```
   |
19 |   installPhase =
   |   ^
```
--------

Result of `nixpkgs-review pr 124108` at c6e74ad4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- betterlockscreen

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/misc/screensavers/betterlockscreen/default.nix:19:3:
```
   |
19 |   installPhase =
   |   ^
```
