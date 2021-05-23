From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marvin: 21.3.0 -> 21.9.0
Date: Sun, 23 May 2021 04:01:39 +0000
Message-ID: <124094.c846497934@nixpkgs.nixlore.dev>
In-Reply-To: <124094@nixpkgs.nixlore.dev>
References: <124094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124094#issuecomment-846497934
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124094` at cb70ce62 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- marvin

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/science/chemistry/marvin/default.nix:21:3:
```
   |
21 |   installPhase = ''
   |   ^
```
