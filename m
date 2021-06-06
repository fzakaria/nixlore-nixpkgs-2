From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rebar3Relx: ignore deps in other profiles
Date: Sun, 06 Jun 2021 17:10:33 +0000
Message-ID: <125965.c855430732@nixpkgs.nixlore.dev>
In-Reply-To: <125965@nixpkgs.nixlore.dev>
References: <125965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125965#issuecomment-855430732
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125965` at 5948bdba run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- elixir_ls
- erlang-ls
- lfe (lfe_1_3)
- plausible
- rebar3

  9 suggestions:

- warning: unused-argument

Unused argument: `runCommand`.
Near pkgs/development/tools/build-managers/rebar3/default.nix:2:34:
```
  |
2 |   fetchHex, erlang, makeWrapper, runCommand,
  |                                  ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/beam-modules/rebar3-release.nix:44:5:
```
   |
44 |     name = "${name}-${version}";
   |     ^
```
Near pkgs/development/beam-modules/rebar3-release.nix:45:12:
```
   |
45 |     inherit version;
   |            ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/beam-modules/erlang-ls/default.nix:29:3:
```
   |
29 |   checkPhase = ''
   |   ^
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

Near lib/attrsets.nix:212:41:
```
    |
212 |   nameValuePair = name: value: { inherit name value; };
    |                                         ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/tools/build-managers/rebar3/default.nix:38:5:
```
   |
38 |     buildPhase = ''
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/beam-modules/rebar3-release.nix:91:5:
```
   |
91 |     meta = {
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
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near lib/attrsets.nix:212:41:
```
    |
212 |   nameValuePair = name: value: { inherit name value; };
    |                                         ^
```
--------

Result of `nixpkgs-review pr 125965` at 5948bdba run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- elixir_ls
- erlang-ls
- lfe (lfe_1_3)
- plausible
- rebar3
