From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epubcheck: 4.2.4 -> 4.2.6
Date: Sun, 08 Aug 2021 13:43:52 +0000
Message-ID: <133119.c894799966@nixpkgs.nixlore.dev>
In-Reply-To: <133119@nixpkgs.nixlore.dev>
References: <133119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133119#issuecomment-894799966
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133119` at 02130271 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- epubcheck

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/text/epubcheck/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
