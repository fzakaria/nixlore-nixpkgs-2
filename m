From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hashlink: init at 1.11
Date: Sun, 14 Mar 2021 15:17:40 +0000
Message-ID: <116321.c798925240@nixpkgs.nixlore.dev>
In-Reply-To: <116321@nixpkgs.nixlore.dev>
References: <116321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116321#issuecomment-798925240
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116321` at a57bd290 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- hashlink <https://gist.github.com/2e17e2314f891801a8c5a9bdbaef2669>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/hashlink/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 116321` at a57bd290 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build (new failures):

- hashlink <https://gist.github.com/45f1a4bfdea04236ed7e93aac6166c3b>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/hashlink/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
