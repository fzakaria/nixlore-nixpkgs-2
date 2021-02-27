From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cyberpunk-neon: init at unstable-2021-02-02
Date: Sat, 27 Feb 2021 01:01:01 +0000
Message-ID: <114522.c786971785@nixpkgs.nixlore.dev>
In-Reply-To: <114522@nixpkgs.nixlore.dev>
References: <114522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114522#issuecomment-786971785
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114522` at d9ebac56 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- cyberpunk-neon <https://gist.github.com/7486e900b4be117244a7f5cfc690af24>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/themes/cyberpunk-neon/default.nix:16:5:
```
   |
16 |     installPhase = ''
   |     ^
```
--------

Result of `nixpkgs-review pr 114522` at d9ebac56 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- cyberpunk-neon <https://gist.github.com/4d85f8507cf6421f3978e60269595921>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/themes/cyberpunk-neon/default.nix:16:5:
```
   |
16 |     installPhase = ''
   |     ^
```
