From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codeql: 2.4.6 -> 2.5.0
Date: Sat, 27 Mar 2021 08:41:24 +0000
Message-ID: <117763.c808692506@nixpkgs.nixlore.dev>
In-Reply-To: <117763@nixpkgs.nixlore.dev>
References: <117763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117763#issuecomment-808692506
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117763` at 4d1b488f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- codeql

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/analysis/codeql/default.nix:42:3:
```
   |
42 |   installPhase = ''
   |   ^
```
