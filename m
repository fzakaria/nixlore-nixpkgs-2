From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeplane: init at 1.8.11
Date: Sun, 21 Feb 2021 18:46:03 +0000
Message-ID: <113935.c782905441@nixpkgs.nixlore.dev>
In-Reply-To: <113935@nixpkgs.nixlore.dev>
References: <113935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113935#issuecomment-782905441
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113935` at 79c46549 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- freeplane <https://gist.github.com/607496a6603f628020ca6f174c7e3286>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/freeplane/default.nix:19:3:
```
   |
19 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 113935` at 79c46549 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- freeplane <https://gist.github.com/73baf6b4182a4c5c654f2975c722e9e7>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/freeplane/default.nix:19:3:
```
   |
19 |   installPhase = ''
   |   ^
```
