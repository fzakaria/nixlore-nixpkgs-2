From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] php: Multiple package and extension updates
Date: Sat, 26 Jun 2021 00:44:02 +0000
Message-ID: <128087.c868897214@nixpkgs.nixlore.dev>
In-Reply-To: <128087@nixpkgs.nixlore.dev>
References: <128087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128087#issuecomment-868897214
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128087` at 646a411c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages built successfully:

- php74Extensions.event
- php74Extensions.igbinary
- php74Extensions.imagick
- php74Extensions.protobuf
- php74Packages.php-cs-fixer
- php74Packages.phpstan
- php74Packages.psalm
- php80Extensions.event
- php80Extensions.igbinary
- php80Extensions.imagick
- php80Extensions.protobuf
- php80Packages.php-cs-fixer
- php80Packages.phpstan
- php80Packages.psalm

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/php-packages/phpstan/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/php-packages/php-cs-fixer/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/php-packages/psalm/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
