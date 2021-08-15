From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpg_query: 13-2.0.5 -> 13-2.0.7
Date: Sun, 15 Aug 2021 05:29:32 +0000
Message-ID: <134003.c898998093@nixpkgs.nixlore.dev>
In-Reply-To: <134003@nixpkgs.nixlore.dev>
References: <134003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134003#issuecomment-898998093
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134003` at 6929f2b2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- libpg_query

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/libpg_query/default.nix:18:3:
```
   |
18 |   installPhase = ''
   |   ^
```
