From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trenchbroom, ericw-tools: init
Date: Wed, 15 Sep 2021 20:06:30 +0000
Message-ID: <138042.c920338996@nixpkgs.nixlore.dev>
In-Reply-To: <138042@nixpkgs.nixlore.dev>
References: <138042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138042#issuecomment-920338996
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138042` at 0b27b376 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- ericw-tools
- trenchbroom

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/ericw-tools/default.nix:20:3:
```
   |
20 |   installPhase = ''
   |   ^
```
