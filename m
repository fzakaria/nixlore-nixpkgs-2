From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teamspeak_server: 3.13.2 -> 3.13.3
Date: Thu, 25 Mar 2021 08:39:13 +0000
Message-ID: <117563.c806468362@nixpkgs.nixlore.dev>
In-Reply-To: <117563@nixpkgs.nixlore.dev>
References: <117563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117563#issuecomment-806468362
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117563` at 2589e928 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- teamspeak_server

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/instant-messengers/teamspeak/server.nix:20:3:
```
   |
20 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 117563` at 2589e928 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- teamspeak_server

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/instant-messengers/teamspeak/server.nix:20:3:
```
   |
20 |   installPhase = ''
   |   ^
```
