From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ergo: 4.0.10 -> 4.0.11
Date: Tue, 25 May 2021 03:58:35 +0000
Message-ID: <124328.c847510550@nixpkgs.nixlore.dev>
In-Reply-To: <124328@nixpkgs.nixlore.dev>
References: <124328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124328#issuecomment-847510550
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124328` at 1b58b42d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ergo

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/blockchains/ergo/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
