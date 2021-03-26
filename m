From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picard-tools: 2.25.0 -> 2.25.1
Date: Fri, 26 Mar 2021 03:34:58 +0000
Message-ID: <117648.c807911436@nixpkgs.nixlore.dev>
In-Reply-To: <117648@nixpkgs.nixlore.dev>
References: <117648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117648#issuecomment-807911436
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117648` at 49e4c1e3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
