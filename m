From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterlockscreen 3.2.0 -> 4.0.0
Date: Tue, 10 Aug 2021 02:17:41 +0000
Message-ID: <133306.c895676637@nixpkgs.nixlore.dev>
In-Reply-To: <133306@nixpkgs.nixlore.dev>
References: <133306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133306#issuecomment-895676637
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133306` at 2f59b54e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- betterlockscreen

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook postInstall`.

Near pkgs/misc/screensavers/betterlockscreen/default.nix:33:3:
```
   |
33 |   installPhase =
   |   ^
```
--------

Result of `nixpkgs-review pr 133306` at 2f59b54e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- betterlockscreen

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook postInstall`.

Near pkgs/misc/screensavers/betterlockscreen/default.nix:33:3:
```
   |
33 |   installPhase =
   |   ^
```
