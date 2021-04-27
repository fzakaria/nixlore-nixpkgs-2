From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koreader: 2021.03 -> 2021.04
Date: Tue, 27 Apr 2021 05:25:55 +0000
Message-ID: <120816.c827321878@nixpkgs.nixlore.dev>
In-Reply-To: <120816@nixpkgs.nixlore.dev>
References: <120816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120816#issuecomment-827321878
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120816` at fda5fdaf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- koreader

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/koreader/default.nix:30:3:
```
   |
30 |   installPhase = ''
   |   ^
```
