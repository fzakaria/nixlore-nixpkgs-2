From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "river: refactor"
Date: Sat, 01 May 2021 16:42:26 +0000
Message-ID: <121405.c830659590@nixpkgs.nixlore.dev>
In-Reply-To: <121405@nixpkgs.nixlore.dev>
References: <121405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121405#issuecomment-830659590
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121405` at 8776e9a6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- river

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/window-managers/river/default.nix:26:3:
```
   |
26 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 121405` at 8776e9a6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- river
