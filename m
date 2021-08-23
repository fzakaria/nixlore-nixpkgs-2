From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picard-tools: 2.25.7 -> 2.26.0
Date: Mon, 23 Aug 2021 18:41:24 +0000
Message-ID: <135255.c904018358@nixpkgs.nixlore.dev>
In-Reply-To: <135255@nixpkgs.nixlore.dev>
References: <135255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135255#issuecomment-904018358
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135255` at 742cd800 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- picard-tools

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/science/biology/picard-tools/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
