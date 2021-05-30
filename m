From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] numix-solarized-gtk-theme: 20200910 -> 20210522
Date: Sun, 30 May 2021 04:04:01 +0000
Message-ID: <124939.c850936180@nixpkgs.nixlore.dev>
In-Reply-To: <124939@nixpkgs.nixlore.dev>
References: <124939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124939#issuecomment-850936180
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124939` at 32e3012c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
--------

Result of `nixpkgs-review pr 124939` at 32e3012c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
