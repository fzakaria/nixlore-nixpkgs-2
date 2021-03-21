From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bearssl: init at 0.6 & s6-networking bearssl backend
Date: Sun, 21 Mar 2021 19:24:56 +0000
Message-ID: <117136.c803645505@nixpkgs.nixlore.dev>
In-Reply-To: <117136@nixpkgs.nixlore.dev>
References: <117136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117136#issuecomment-803645505
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117136` at 1f1c0a61 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- bearssl <https://gist.github.com/46a01c38c4701122fadb908ccbb0e1f3>
- s6-networking <https://gist.github.com/94e12002923b8918606f9e870635fe46> (skawarePackages.s6-networking)

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/bearssl/default.nix:21:3:
```
   |
21 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 117136` at 1f1c0a61 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- bearssl <https://gist.github.com/6ee2941272dc9c9dd3380ea3ccaff063>
- s6-networking <https://gist.github.com/c7604b8da64339abb2bcd366ecdfc699> (skawarePackages.s6-networking)

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/bearssl/default.nix:21:3:
```
   |
21 |   installPhase = ''
   |   ^
```
