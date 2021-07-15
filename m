From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wofi-emoji: init at unstable-2021-05-24
Date: Thu, 15 Jul 2021 10:52:14 +0000
Message-ID: <130260.c880596646@nixpkgs.nixlore.dev>
In-Reply-To: <130260@nixpkgs.nixlore.dev>
References: <130260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130260#issuecomment-880596646
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130260` at 884a6dcf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- wofi-emoji

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/wofi-emoji/default.nix:39:3:
```
   |
39 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/misc/wofi-emoji/default.nix:35:3:
```
   |
35 |   buildPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 130260` at 89b9f509 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- wofi-emoji
