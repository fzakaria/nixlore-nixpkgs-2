From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.psysh: 0.10.4 -> 0.10.8
Date: Fri, 14 May 2021 14:37:08 +0000
Message-ID: <122991.c841284444@nixpkgs.nixlore.dev>
In-Reply-To: <122991@nixpkgs.nixlore.dev>
References: <122991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122991#issuecomment-841284444
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122991` at 6e850034 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- php73Packages.psysh
- php74Packages.psysh
- php80Packages.psysh

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/php-packages/psysh/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
