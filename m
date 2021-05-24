From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rebar3: 3.16.0 -> 3.16.1
Date: Mon, 24 May 2021 15:12:59 +0000
Message-ID: <124268.c847111719@nixpkgs.nixlore.dev>
In-Reply-To: <124268@nixpkgs.nixlore.dev>
References: <124268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124268#issuecomment-847111719
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124268` at 81b78eb7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- lfe_1_2

  5 packages built successfully:

- elixir_ls
- erlang-ls
- lfe (lfe_1_3)
- rebar3
- relxExe

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/build-managers/rebar3/default.nix:42:5:
```
   |
42 |     installPhase = ''
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/tools/build-managers/rebar3/default.nix:38:5:
```
   |
38 |     buildPhase = ''
   |     ^
```
--------

Result of `nixpkgs-review pr 124268` at 81b78eb7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- lfe_1_2

  5 packages built successfully:

- elixir_ls
- erlang-ls
- lfe (lfe_1_3)
- rebar3
- relxExe
