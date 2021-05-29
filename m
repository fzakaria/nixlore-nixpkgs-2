From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.packages.deployer: install shell completions
Date: Sat, 29 May 2021 01:47:32 +0000
Message-ID: <124817.c850748056@nixpkgs.nixlore.dev>
In-Reply-To: <124817@nixpkgs.nixlore.dev>
References: <124817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124817#issuecomment-850748056
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124817` at 7fc20593 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- php73Packages.deployer
- php74Packages.deployer
- php80Packages.deployer

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/php-packages/deployer/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
