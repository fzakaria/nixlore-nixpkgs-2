From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] marvin: 21.3.0 -> 21.9.0
Date: Wed, 02 Jun 2021 15:50:08 +0000
Message-ID: <125389.c853142021@nixpkgs.nixlore.dev>
In-Reply-To: <125389@nixpkgs.nixlore.dev>
References: <125389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125389#issuecomment-853142021
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125389` at c74399e7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
