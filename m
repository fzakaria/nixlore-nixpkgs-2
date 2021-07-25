From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p4: 2020.1.2007551 -> 2020.1.2156517
Date: Sun, 25 Jul 2021 10:54:56 +0000
Message-ID: <131292.c886183094@nixpkgs.nixlore.dev>
In-Reply-To: <131292@nixpkgs.nixlore.dev>
References: <131292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131292#issuecomment-886183094
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131292` at 54d3408b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- p4

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/version-management/p4/default.nix:18:3:
```
   |
18 |   installPhase = ''
   |   ^
```
