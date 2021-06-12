From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skytemple-files: add support for patches
Date: Sat, 12 Jun 2021 19:03:41 +0000
Message-ID: <126676.c860095526@nixpkgs.nixlore.dev>
In-Reply-To: <126676@nixpkgs.nixlore.dev>
References: <126676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126676#issuecomment-860095526
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126676` at 8b364280 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- python38Packages.skytemple-dtef
- python38Packages.skytemple-files
- python38Packages.skytemple-ssb-debugger
- python39Packages.skytemple-dtef
- python39Packages.skytemple-files
- python39Packages.skytemple-ssb-debugger
- skytemple

--------

Result of `nixpkgs-review pr 126676` at 8b364280 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- armips
- python38Packages.skytemple-dtef
- python38Packages.skytemple-files
- python38Packages.skytemple-ssb-debugger
- python39Packages.skytemple-dtef
- python39Packages.skytemple-files
- python39Packages.skytemple-ssb-debugger
- skytemple

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/armips/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
