From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basex: fix Icon= store path to point to nix store.
Date: Tue, 14 Sep 2021 06:53:18 +0000
Message-ID: <137699.c918862636@nixpkgs.nixlore.dev>
In-Reply-To: <137699@nixpkgs.nixlore.dev>
References: <137699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137699#issuecomment-918862636
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137699` at b2500edc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- basex

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/text/xml/basex/default.nix:28:3:
```
   |
28 |   installPhase = ''
   |   ^
```
