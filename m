From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rebar3: 3.16.1 -> 3.17.0
Date: Sat, 11 Sep 2021 01:03:46 +0000
Message-ID: <137306.c917309711@nixpkgs.nixlore.dev>
In-Reply-To: <137306@nixpkgs.nixlore.dev>
References: <137306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137306#issuecomment-917309711
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137306` at 38a0b95b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- pleroma

  7 packages built successfully:

- elixir_ls
- elvis-erlang
- erlang-ls
- erlfmt
- lfe (lfe_1_3)
- plausible
- rebar3

--------

Result of `nixpkgs-review pr 137306` at 38a0b95b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- pleroma

  7 packages built successfully:

- elixir_ls
- elvis-erlang
- erlang-ls
- erlfmt
- lfe (lfe_1_3)
- plausible
- rebar3

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/tools/build-managers/rebar3/default.nix:38:5:
```
   |
38 |     buildPhase = ''
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/tools/build-managers/rebar3/default.nix:42:5:
```
   |
42 |     checkPhase = ''
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/build-managers/rebar3/default.nix:48:5:
```
   |
48 |     installPhase = ''
   |     ^
```
