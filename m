From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakounePlugins.kak-ansi: 0.2.1 -> 0.2.3
Date: Mon, 22 Mar 2021 18:41:40 +0000
Message-ID: <117247.c804302892@nixpkgs.nixlore.dev>
In-Reply-To: <117247@nixpkgs.nixlore.dev>
References: <117247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117247#issuecomment-804302892
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117247` at 321318e5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kakounePlugins.kak-ansi

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/editors/kakoune/plugins/overrides.nix:46:5:
```
   |
46 |     installPhase = ''
   |     ^
```
--------

Result of `nixpkgs-review pr 117247` at 321318e5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kakounePlugins.kak-ansi

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/editors/kakoune/plugins/overrides.nix:46:5:
```
   |
46 |     installPhase = ''
   |     ^
```
