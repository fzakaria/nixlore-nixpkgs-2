From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antsimulator: init at 1.2
Date: Tue, 06 Apr 2021 01:07:04 +0000
Message-ID: <118636.c813751151@nixpkgs.nixlore.dev>
In-Reply-To: <118636@nixpkgs.nixlore.dev>
References: <118636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118636#issuecomment-813751151
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118636` at a2460b8d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- antsimulator

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/games/antsimulator/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
