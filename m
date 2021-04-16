From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jhead: 3.04 -> 3.06.0.1
Date: Fri, 16 Apr 2021 15:30:13 +0000
Message-ID: <119624.c821257819@nixpkgs.nixlore.dev>
In-Reply-To: <119624@nixpkgs.nixlore.dev>
References: <119624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119624#issuecomment-821257819
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119624` at cfce3601 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- vimiv

  2 packages built successfully:

- image_optim
- jhead

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/graphics/jhead/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 119624` at 9d3df0cc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- vimiv

  1 package built successfully:

- jhead
