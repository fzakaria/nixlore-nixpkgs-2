From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-canary: 0.0.123 -> 0.0.124
Date: Fri, 04 Jun 2021 19:10:05 +0000
Message-ID: <125717.c854944626@nixpkgs.nixlore.dev>
In-Reply-To: <125717@nixpkgs.nixlore.dev>
References: <125717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125717#issuecomment-854944626
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125717` at f3dac01a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- discord
- discord-canary
- discord-ptb

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/instant-messengers/discord/base.nix:43:3:
```
   |
43 |   installPhase = ''
   |   ^
```
