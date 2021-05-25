From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wooting-udev-rules: add Lekker Edition rules
Date: Tue, 25 May 2021 14:33:26 +0000
Message-ID: <124380.c847921898@nixpkgs.nixlore.dev>
In-Reply-To: <124380@nixpkgs.nixlore.dev>
References: <124380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124380#issuecomment-847921898
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124380` at 0928e35c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- wooting-udev-rules

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/os-specific/linux/wooting-udev-rules/default.nix:12:3:
```
   |
12 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 124380` at 0928e35c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- wootility
- wooting-udev-rules

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/os-specific/linux/wooting-udev-rules/default.nix:12:3:
```
   |
12 |   installPhase = ''
   |   ^
```
