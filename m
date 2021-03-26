From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php73Packages.phpstan: 0.12.81 -> 0.12.82
Date: Fri, 26 Mar 2021 03:42:19 +0000
Message-ID: <117650.c807913518@nixpkgs.nixlore.dev>
In-Reply-To: <117650@nixpkgs.nixlore.dev>
References: <117650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117650#issuecomment-807913518
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117650` at 9118019c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- php73Packages.phpstan
- php74Packages.phpstan
- php80Packages.phpstan

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/php-packages/phpstan/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
