From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avocode: 4.15.0 -> 4.15.1
Date: Sat, 21 Aug 2021 22:05:17 +0000
Message-ID: <134973.c903181755@nixpkgs.nixlore.dev>
In-Reply-To: <134973@nixpkgs.nixlore.dev>
References: <134973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134973#issuecomment-903181755
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134973` at 2e1d8566 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- avocode

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/graphics/avocode/default.nix:73:3:
```
   |
73 |   installPhase = ''
   |   ^
```
