From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: 0.14.2 -> 0.14.3
Date: Wed, 07 Jul 2021 06:53:42 +0000
Message-ID: <129497.c875337546@nixpkgs.nixlore.dev>
In-Reply-To: <129497@nixpkgs.nixlore.dev>
References: <129497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129497#issuecomment-875337546
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129497` at 655dc5b6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- pulp
- purescript

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/purescript/purescript/default.nix:43:3:
```
   |
43 |   installPhase = ''
   |   ^
```
