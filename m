From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nzbhydra2: 3.8.0 -> 3.13.2
Date: Tue, 06 Apr 2021 08:36:51 +0000
Message-ID: <118641.c813940514@nixpkgs.nixlore.dev>
In-Reply-To: <118641@nixpkgs.nixlore.dev>
References: <118641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118641#issuecomment-813940514
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118641` at dec12174 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- nzbhydra2

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/nzbhydra2/default.nix:15:3:
```
   |
15 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 118641` at dec12174 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- nzbhydra2
