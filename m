From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insync-v3: 3.3.5.40925 -> 3.5.1.50115
Date: Sat, 14 Aug 2021 20:37:03 +0000
Message-ID: <133982.c898956232@nixpkgs.nixlore.dev>
In-Reply-To: <133982@nixpkgs.nixlore.dev>
References: <133982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133982#issuecomment-898956232
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133982` at d0a25a21 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- insync-v3

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/insync/v3.nix:56:3:
```
   |
56 |   installPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `glib`.
Near pkgs/applications/networking/insync/v3.nix:7:3:
```
  |
7 | , glib
  |   ^
```
- warning: unused-argument

Unused argument: `glibc`.
Near pkgs/applications/networking/insync/v3.nix:6:3:
```
  |
6 | , glibc
  |   ^
```
