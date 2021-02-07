From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbxplorer: 2.1.46 -> 2.1.49 & btcpayserver: 1.0.5.9 -> 1.0.6.8
Date: Sun, 07 Feb 2021 19:01:51 +0000
Message-ID: <112319.c774735252@nixpkgs.nixlore.dev>
In-Reply-To: <112319@nixpkgs.nixlore.dev>
References: <112319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112319#issuecomment-774735252
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112319` at 60d22c24 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- btcpayserver <https://gist.github.com/d91ef7c0091f0f4ceebe1c90cca303af>
- nbxplorer <https://gist.github.com/1f5b737aa775ed15198154c7d116e758>

  4 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/blockchains/btcpayserver/default.nix:29:3:
```
   |
29 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/blockchains/nbxplorer/default.nix:29:3:
```
   |
29 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/blockchains/btcpayserver/default.nix:43:3:
```
   |
43 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/blockchains/nbxplorer/default.nix:41:3:
```
   |
41 |   installPhase = ''
   |   ^
```
