From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i2pd: 2.37.0 -> 2.38.0
Date: Tue, 18 May 2021 05:53:45 +0000
Message-ID: <123452.c842864537@nixpkgs.nixlore.dev>
In-Reply-To: <123452@nixpkgs.nixlore.dev>
References: <123452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123452#issuecomment-842864537
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123452` at b0618f22 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- i2pd
- tests.trivial

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/networking/i2pd/default.nix:33:3:
```
   |
33 |   installPhase = ''
   |   ^
```
