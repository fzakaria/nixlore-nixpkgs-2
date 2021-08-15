From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vassal: 3.5.3 -> 3.5.8
Date: Sun, 15 Aug 2021 11:49:30 +0000
Message-ID: <134061.c899038452@nixpkgs.nixlore.dev>
In-Reply-To: <134061@nixpkgs.nixlore.dev>
References: <134061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134061#issuecomment-899038452
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134061` at 5c91293c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- vassal

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/games/vassal/default.nix:14:3:
```
   |
14 |   installPhase = ''
   |   ^
```
