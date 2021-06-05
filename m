From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stochas: 1.3.4 -> 1.3.5
Date: Sat, 05 Jun 2021 22:30:05 +0000
Message-ID: <125852.c855304417@nixpkgs.nixlore.dev>
In-Reply-To: <125852@nixpkgs.nixlore.dev>
References: <125852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125852#issuecomment-855304417
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125852` at 8240b5ad run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- stochas

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/audio/stochas/default.nix:21:3:
```
   |
21 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 125852` at 8240b5ad run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- stochas
