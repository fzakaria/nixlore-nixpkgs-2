From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] facetimehd-firmware: deprecate phases
Date: Tue, 27 Jul 2021 05:49:44 +0000
Message-ID: <131594.c887229046@nixpkgs.nixlore.dev>
In-Reply-To: <131594@nixpkgs.nixlore.dev>
References: <131594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131594#issuecomment-887229046
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131594` at da2d48a0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- facetimehd-firmware

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/os-specific/linux/firmware/facetimehd-firmware/default.nix:51:3:
```
   |
51 |   buildPhase = ''
   |   ^
```
