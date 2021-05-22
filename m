From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] vault: 1.6.4 -> 1.6.5
Date: Sat, 22 May 2021 08:12:46 +0000
Message-ID: <123985.c846373114@nixpkgs.nixlore.dev>
In-Reply-To: <123985@nixpkgs.nixlore.dev>
References: <123985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123985#issuecomment-846373114
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123985` at 8fdc9d20 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- vault
- vault-bin

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/security/vault/vault-bin.nix:37:3:
```
   |
37 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 123985` at 8fdc9d20 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- vault
- vault-bin

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/security/vault/vault-bin.nix:37:3:
```
   |
37 |   installPhase = ''
   |   ^
```
