From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numix-solarized-gtk-theme: 20200910 -> 20210522
Date: Sun, 23 May 2021 15:05:19 +0000
Message-ID: <124161.c846577503@nixpkgs.nixlore.dev>
In-Reply-To: <124161@nixpkgs.nixlore.dev>
References: <124161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124161#issuecomment-846577503
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124161` at 28ae2198 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- numix-solarized-gtk-theme

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/data/themes/numix-solarized/default.nix:23:3:
```
   |
23 |   buildPhase = "true";
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/themes/numix-solarized/default.nix:25:3:
```
   |
25 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 124161` at 9b743d9b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- numix-solarized-gtk-theme

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/data/themes/numix-solarized/default.nix:23:3:
```
   |
23 |   buildPhase = "true";
   |   ^
```
