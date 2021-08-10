From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxmark3-rrg: 4.9237 -> 4.13441
Date: Tue, 10 Aug 2021 18:42:40 +0000
Message-ID: <133281.c896227001@nixpkgs.nixlore.dev>
In-Reply-To: <133281@nixpkgs.nixlore.dev>
References: <133281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133281#issuecomment-896227001
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133281` at 1bd9c358 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- proxmark3-rrg

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/security/proxmark3/proxmark3-rrg.nix:27:3:
```
   |
27 |   installPhase = ''
   |   ^
```
