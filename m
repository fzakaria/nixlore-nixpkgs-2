From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jotta-cli: 0.9.39536 -> 0.11.44593
Date: Mon, 07 Jun 2021 08:41:43 +0000
Message-ID: <126049.c855732160@nixpkgs.nixlore.dev>
In-Reply-To: <126049@nixpkgs.nixlore.dev>
References: <126049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126049#issuecomment-855732160
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126049` at 8d062c0e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- jotta-cli

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/jotta-cli/default.nix:15:3:
```
   |
15 |   installPhase = ''
   |   ^
```
