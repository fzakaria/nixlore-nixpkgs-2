From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cen64: unstable-2020-02-20 -> unstable-2021-03-12
Date: Tue, 23 Mar 2021 19:35:16 +0000
Message-ID: <117384.c805177890@nixpkgs.nixlore.dev>
In-Reply-To: <117384@nixpkgs.nixlore.dev>
References: <117384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117384#issuecomment-805177890
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117384` at 397efba4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cen64

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/misc/emulators/cen64/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
