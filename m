From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcloud: 1.9.1 -> 1.9.2
Date: Tue, 25 May 2021 09:31:13 +0000
Message-ID: <124357.c847712960@nixpkgs.nixlore.dev>
In-Reply-To: <124357@nixpkgs.nixlore.dev>
References: <124357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124357#issuecomment-847712960
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124357` at 6bc4bf83 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pcloud

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/pcloud/default.nix:67:3:
```
   |
67 |   installPhase = ''
   |   ^
```
