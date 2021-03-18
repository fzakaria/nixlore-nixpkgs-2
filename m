From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nano-wallet: 20.0 -> 21.3
Date: Thu, 18 Mar 2021 22:04:17 +0000
Message-ID: <116780.c802336233@nixpkgs.nixlore.dev>
In-Reply-To: <116780@nixpkgs.nixlore.dev>
References: <116780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116780#issuecomment-802336233
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116780` at d131e019 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- nano-wallet <https://gist.github.com/92f5e62a4b75db99406f22a092101938>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/blockchains/nano-wallet/default.nix:35:3:
```
   |
35 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/applications/blockchains/nano-wallet/default.nix:39:3:
```
   |
39 |   checkPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 116780` at d131e019 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- nano-wallet <https://gist.github.com/b276dc4202a7649275a79bedfc843023>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/blockchains/nano-wallet/default.nix:35:3:
```
   |
35 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/applications/blockchains/nano-wallet/default.nix:39:3:
```
   |
39 |   checkPhase = ''
   |   ^
```
