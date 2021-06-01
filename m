From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avocode: 4.14.0 -> 4.14.1
Date: Tue, 01 Jun 2021 15:51:14 +0000
Message-ID: <125239.c852236167@nixpkgs.nixlore.dev>
In-Reply-To: <125239@nixpkgs.nixlore.dev>
References: <125239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125239#issuecomment-852236167
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125239` at 7a8c9be6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- avocode

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/graphics/avocode/default.nix:73:3:
```
   |
73 |   installPhase = ''
   |   ^
```
