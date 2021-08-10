From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geekbench: 5.4.0 -> 5.4.1
Date: Tue, 10 Aug 2021 10:44:14 +0000
Message-ID: <133324.c895924818@nixpkgs.nixlore.dev>
In-Reply-To: <133324@nixpkgs.nixlore.dev>
References: <133324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133324#issuecomment-895924818
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133324` at f9ec4117 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- geekbench

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/geekbench/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
