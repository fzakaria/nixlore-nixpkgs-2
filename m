From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] purescript: 0.14.0 -> 0.14.2
Date: Sun, 06 Jun 2021 01:12:10 +0000
Message-ID: <125883.c855319308@nixpkgs.nixlore.dev>
In-Reply-To: <125883@nixpkgs.nixlore.dev>
References: <125883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125883#issuecomment-855319308
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125883` at 8f2ea9a9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
