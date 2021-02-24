From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svtplay-dl: 2.8 -> 3.0
Date: Wed, 24 Feb 2021 21:20:36 +0000
Message-ID: <114275.c785392103@nixpkgs.nixlore.dev>
In-Reply-To: <114275@nixpkgs.nixlore.dev>
References: <114275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114275#issuecomment-785392103
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114275` at 3b2c6af9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- svtplay-dl <https://gist.github.com/67cf2a81f1b01d874766c0222d6c9518>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/tools/misc/svtplay-dl/default.nix:41:3:
```
   |
41 |   checkPhase = ''
   |   ^
```
