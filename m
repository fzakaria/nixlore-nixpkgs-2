From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterlockscreen: 3.0.1 -> 3.1.0
Date: Tue, 18 May 2021 06:22:44 +0000
Message-ID: <123457.c842881960@nixpkgs.nixlore.dev>
In-Reply-To: <123457@nixpkgs.nixlore.dev>
References: <123457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123457#issuecomment-842881960
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123457` at d1a2274f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- betterlockscreen
- tests.trivial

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

Result of `nixpkgs-review pr 123457` at d1a2274f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
