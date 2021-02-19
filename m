From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koreader: 2021.01.1 -> 2021.02
Date: Fri, 19 Feb 2021 01:20:24 +0000
Message-ID: <113664.c781747435@nixpkgs.nixlore.dev>
In-Reply-To: <113664@nixpkgs.nixlore.dev>
References: <113664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113664#issuecomment-781747435
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113664` at 5027d988 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- koreader <https://gist.github.com/ab61ed056a4251ed4efb775a7863513e>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/koreader/default.nix:30:3:
```
   |
30 |   installPhase = ''
   |   ^
```
