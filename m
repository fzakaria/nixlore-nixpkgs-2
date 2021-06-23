From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amidst: use jre instead of jre8
Date: Wed, 23 Jun 2021 08:49:03 +0000
Message-ID: <127853.c866653326@nixpkgs.nixlore.dev>
In-Reply-To: <127853@nixpkgs.nixlore.dev>
References: <127853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127853#issuecomment-866653326
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127853` at afb2e12e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- amidst

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/games/amidst/default.nix:20:3:
```
   |
20 |   installPhase = ''
   |   ^
```
