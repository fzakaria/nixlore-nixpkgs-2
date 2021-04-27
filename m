From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpPackages.composer: 2.0.12 -> 2.0.13, 1.10.15 -> 1.10.22
Date: Tue, 27 Apr 2021 12:29:00 +0000
Message-ID: <120855.c827567372@nixpkgs.nixlore.dev>
In-Reply-To: <120855@nixpkgs.nixlore.dev>
References: <120855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120855#issuecomment-827567372
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120855` at 29dbf71a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages built successfully:

- adminer
- bookstack
- php73Packages.composer
- php73Packages.composer1
- php73Packages.php-parallel-lint
- php74Packages.composer
- php74Packages.composer1
- php74Packages.php-parallel-lint
- php80Packages.composer
- php80Packages.composer1
- php80Packages.php-parallel-lint

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/php-packages/composer/default.nix:18:3:
```
   |
18 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/php-packages/composer/1.x.nix:18:3:
```
   |
18 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 120855` at 29dbf71a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- adminer
- bookstack
