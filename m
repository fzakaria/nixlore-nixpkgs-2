From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ppsspp: 1.10.3 -> 1.11
Date: Mon, 08 Feb 2021 19:10:16 +0000
Message-ID: <112427.c775375546@nixpkgs.nixlore.dev>
In-Reply-To: <112427@nixpkgs.nixlore.dev>
References: <112427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112427#issuecomment-775375546
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112427` at f7d56b34 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- ppsspp <https://gist.github.com/da90a6696449ce0fced95a410da79cc5>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/misc/emulators/ppsspp/default.nix:56:3:
```
   |
56 |   installPhase = ''
   |   ^
```
