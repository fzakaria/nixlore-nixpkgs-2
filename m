From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: 0.11.5 -> 0.11.9
Date: Sat, 27 Mar 2021 18:13:54 +0000
Message-ID: <117817.c808777563@nixpkgs.nixlore.dev>
In-Reply-To: <117817@nixpkgs.nixlore.dev>
References: <117817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117817#issuecomment-808777563
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117817` at 07e41e37 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- obsidian

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/obsidian/default.nix:43:3:
```
   |
43 |   installPhase = ''
   |   ^
```
