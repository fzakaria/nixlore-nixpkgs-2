From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portfolio: 0.54.1 -> 0.54.2
Date: Sun, 15 Aug 2021 23:22:42 +0000
Message-ID: <134129.c899126064@nixpkgs.nixlore.dev>
In-Reply-To: <134129@nixpkgs.nixlore.dev>
References: <134129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134129#issuecomment-899126064
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134129` at 6d9e4ada run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- portfolio

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/office/portfolio/default.nix:45:3:
```
   |
45 |   installPhase = ''
   |   ^
```
