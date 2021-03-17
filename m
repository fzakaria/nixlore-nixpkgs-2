From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gremlin-console: 3.4.8 -> 3.4.10
Date: Wed, 17 Mar 2021 22:15:32 +0000
Message-ID: <116673.c801477453@nixpkgs.nixlore.dev>
In-Reply-To: <116673@nixpkgs.nixlore.dev>
References: <116673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116673#issuecomment-801477453
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116673` at 1e4e6649 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gremlin-console <https://gist.github.com/94ea904d3e4b2f7a002fea3282e28118>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/gremlin-console/default.nix:13:3:
```
   |
13 |   installPhase = ''
   |   ^
```
