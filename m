From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avocode: 4.11.2 -> 4.12.0
Date: Tue, 23 Feb 2021 14:37:47 +0000
Message-ID: <114122.c784247486@nixpkgs.nixlore.dev>
In-Reply-To: <114122@nixpkgs.nixlore.dev>
References: <114122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114122#issuecomment-784247486
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114122` at 8ed20d26 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- avocode <https://gist.github.com/e55cd343311d4086b164c2ba3b460fd4>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/graphics/avocode/default.nix:71:3:
```
   |
71 |   installPhase = ''
   |   ^
```
