From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] discord-canary: 0.0.123 -> 0.0.124
Date: Sun, 06 Jun 2021 04:46:15 +0000
Message-ID: <125899.c855336679@nixpkgs.nixlore.dev>
In-Reply-To: <125899@nixpkgs.nixlore.dev>
References: <125899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125899#issuecomment-855336679
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125899` at 9e1f63c0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
