From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] ccloud-cli: 1.25 > 1.39
Date: Tue, 07 Sep 2021 23:00:51 +0000
Message-ID: <137036.c914680104@nixpkgs.nixlore.dev>
In-Reply-To: <137036@nixpkgs.nixlore.dev>
References: <137036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137036#issuecomment-914680104
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137036` at f201ecec run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ccloud-cli

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/ccloud-cli/default.nix:21:3:
```
   |
21 |   installPhase = ''
   |   ^
```
