From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.packages.deployer: init at 6.8.0
Date: Wed, 05 May 2021 12:53:14 +0000
Message-ID: <121797.c832662710@nixpkgs.nixlore.dev>
In-Reply-To: <121797@nixpkgs.nixlore.dev>
References: <121797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121797#issuecomment-832662710
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121797` at 1c5c5be2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
