From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.packages.phpstan: 0.12.90 -> 0.12.99
Date: Wed, 13 Oct 2021 18:14:19 +0000
Message-ID: <141545.c942586973@nixpkgs.nixlore.dev>
In-Reply-To: <141545@nixpkgs.nixlore.dev>
References: <141545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141545#issuecomment-942586973
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 141545` at c273fe92 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- php74Packages.phpstan
- php80Packages.phpstan

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/php-packages/phpstan/default.nix:18:3:
```
   |
18 |   installPhase = ''
   |   ^
```
