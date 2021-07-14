From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Revert google-fonts update to unstable, fixing Inconsolata
Date: Wed, 14 Jul 2021 19:39:19 +0000
Message-ID: <130209.c880157937@nixpkgs.nixlore.dev>
In-Reply-To: <130209@nixpkgs.nixlore.dev>
References: <130209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130209#issuecomment-880157937
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130209` at 0ffd2b93 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- inconsolata
- ricty

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/fonts/inconsolata/default.nix:8:3:
```
  |
8 |   installPhase = ''
  |   ^
```
--------

Result of `nixpkgs-review pr 130209` at 0ffd2b93 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- inconsolata

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/fonts/inconsolata/default.nix:8:3:
```
  |
8 |   installPhase = ''
  |   ^
```
