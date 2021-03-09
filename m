From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svtplay-dl: 3.0 -> 3.1
Date: Tue, 09 Mar 2021 20:07:33 +0000
Message-ID: <115602.c794389239@nixpkgs.nixlore.dev>
In-Reply-To: <115602@nixpkgs.nixlore.dev>
References: <115602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115602#issuecomment-794389239
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115602` at e3af0b89 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- svtplay-dl <https://gist.github.com/996615c206cd30bef682567a3a23cb5e>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/tools/misc/svtplay-dl/default.nix:41:3:
```
   |
41 |   checkPhase = ''
   |   ^
```
