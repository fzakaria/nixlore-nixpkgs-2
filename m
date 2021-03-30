From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasabiwallet: 1.1.12.5 -> 1.1.12.6
Date: Tue, 30 Mar 2021 21:26:40 +0000
Message-ID: <118107.c810588800@nixpkgs.nixlore.dev>
In-Reply-To: <118107@nixpkgs.nixlore.dev>
References: <118107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118107#issuecomment-810588800
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118107` at ad21bad7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- wasabiwallet

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/blockchains/wasabiwallet/default.nix:46:3:
```
   |
46 |   installPhase = ''
   |   ^
```
