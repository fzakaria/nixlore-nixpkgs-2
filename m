From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zef: 0.9.4 -> 0.11.4
Date: Wed, 10 Feb 2021 00:31:48 +0000
Message-ID: <112578.c776342593@nixpkgs.nixlore.dev>
In-Reply-To: <112578@nixpkgs.nixlore.dev>
References: <112578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112578#issuecomment-776342593
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112578` at 26488dcb run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- zef <https://gist.github.com/50a7e4fbd69cb565fba5a952c6666a22>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/interpreters/rakudo/zef.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
