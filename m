From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php73Packages.php-cs-fixer: 2.18.3 -> 2.18.4
Date: Fri, 26 Mar 2021 03:56:26 +0000
Message-ID: <117652.c807917552@nixpkgs.nixlore.dev>
In-Reply-To: <117652@nixpkgs.nixlore.dev>
References: <117652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117652#issuecomment-807917552
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117652` at 7f416fcc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- php73Packages.php-cs-fixer
- php74Packages.php-cs-fixer
- php80Packages.php-cs-fixer

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/php-packages/php-cs-fixer/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
