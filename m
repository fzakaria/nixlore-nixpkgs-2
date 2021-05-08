From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpc(bf|s): 3.5.8 -> 3.6.0
Date: Sat, 08 May 2021 20:33:24 +0000
Message-ID: <122236.c835501913@nixpkgs.nixlore.dev>
In-Reply-To: <122236@nixpkgs.nixlore.dev>
References: <122236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122236#issuecomment-835501913
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122236` at a0960636 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- php73Packages.phpcbf
- php73Packages.phpcs
- php74Packages.phpcbf
- php74Packages.phpcs
- php80Packages.phpcbf
- php80Packages.phpcs

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/php-packages/phpcbf/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/php-packages/phpcs/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
