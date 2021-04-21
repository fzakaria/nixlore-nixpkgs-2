From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.composer: 2.0.11 -> 2.0.12
Date: Wed, 21 Apr 2021 15:40:44 +0000
Message-ID: <120075.c824162407@nixpkgs.nixlore.dev>
In-Reply-To: <120075@nixpkgs.nixlore.dev>
References: <120075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120075#issuecomment-824162407
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120075` at a9a31573 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- adminer
- bookstack

--------

Result of `nixpkgs-review pr 120075` at a9a31573 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- adminer
- bookstack
- php73Packages.composer
- php73Packages.php-parallel-lint
- php74Packages.composer
- php74Packages.php-parallel-lint
- php80Packages.composer
- php80Packages.php-parallel-lint

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/php-packages/composer/default.nix:18:3:
```
   |
18 |   installPhase = ''
   |   ^
```
