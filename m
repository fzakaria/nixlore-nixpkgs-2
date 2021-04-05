From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rebar3: 3.14.2 -> 3.14.4
Date: Mon, 05 Apr 2021 14:10:35 +0000
Message-ID: <118596.c813412748@nixpkgs.nixlore.dev>
In-Reply-To: <118596@nixpkgs.nixlore.dev>
References: <118596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118596#issuecomment-813412748
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118596` at 63bfd8f8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- lfe_1_2

  3 packages built successfully:

- lfe (lfe_1_3)
- rebar3
- relxExe

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/tools/build-managers/rebar3/default.nix:111:3:
```
    |
111 |   buildPhase = ''
    |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/build-managers/rebar3/default.nix:115:3:
```
    |
115 |   installPhase = ''
    |   ^
```
--------

Result of `nixpkgs-review pr 118596` at 63bfd8f8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- lfe_1_2

  3 packages built successfully:

- lfe (lfe_1_3)
- rebar3
- relxExe
