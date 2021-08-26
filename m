From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] purescript: 0.14.3 -> 0.14.4
Date: Thu, 26 Aug 2021 09:05:42 +0000
Message-ID: <135729.c906229413@nixpkgs.nixlore.dev>
In-Reply-To: <135729@nixpkgs.nixlore.dev>
References: <135729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135729#issuecomment-906229413
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135729` at aff01371 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- pulp
- purescript

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/purescript/purescript/default.nix:44:3:
```
   |
44 |   installPhase = ''
   |   ^
```
