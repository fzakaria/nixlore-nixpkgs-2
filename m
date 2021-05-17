From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add `beamDeps` argument to `rebar3Relx`
Date: Mon, 17 May 2021 21:33:08 +0000
Message-ID: <123384.c842655902@nixpkgs.nixlore.dev>
In-Reply-To: <123384@nixpkgs.nixlore.dev>
References: <123384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123384#issuecomment-842655902
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123384` at 6341e922 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- lfe_1_2

  1 package skipped due to time constraints:

- tests.trivial

  5 packages built successfully:

- elixir_ls
- erlang-ls
- lfe (lfe_1_3)
- rebar3
- relxExe

  12 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near lib/attrsets.nix:212:41:
```
    |
212 |   nameValuePair = name: value: { inherit name value; };
    |                                         ^
```
- warning: unused-argument

Unused argument: `rebar3WithPlugins`.
Near pkgs/development/beam-modules/erlang-ls/default.nix:1:38:
```
  |
1 | { fetchFromGitHub, fetchHex, stdenv, rebar3WithPlugins, rebar3Relx, buildRebar3
  |                                      ^
```
- warning: unused-argument

Unused argument: `writeText`.
Near pkgs/development/beam-modules/rebar3-release.nix:1:11:
```
  |
1 | { stdenv, writeText, writeScript, erlang, rebar3WithPlugins, openssl,
  |           ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/beam-modules/erlang-ls/default.nix:1:30:
```
  |
1 | { fetchFromGitHub, fetchHex, stdenv, rebar3WithPlugins, rebar3Relx, buildRebar3
  |                              ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/tools/build-managers/rebar3/default.nix:47:5:
```
   |
47 |     buildPhase = ''
   |     ^
```
- warning: unused-argument

Unused argument: `writeScript`.
Near pkgs/development/beam-modules/rebar3-release.nix:1:22:
```
  |
1 | { stdenv, writeText, writeScript, erlang, rebar3WithPlugins, openssl,
  |                      ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/build-managers/rebar3/default.nix:51:5:
```
   |
51 |     installPhase = ''
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/beam-modules/rebar3-release.nix:85:5:
```
   |
85 |     meta = {
   |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/beam-modules/rebar3-release.nix:40:5:
```
   |
40 |     name = "${name}-${version}";
   |     ^
```
Near pkgs/development/beam-modules/rebar3-release.nix:41:12:
```
   |
41 |     inherit version;
   |            ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near lib/attrsets.nix:212:41:
```
    |
212 |   nameValuePair = name: value: { inherit name value; };
    |                                         ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/beam-modules/rebar3-release.nix:85:5:
```
   |
85 |     meta = {
   |     ^
```
- warning: unused-argument

Unused argument: `enableDebugInfo`.
Near pkgs/development/beam-modules/rebar3-release.nix:17:3:
```
   |
17 | , enableDebugInfo ? false
   |   ^
```
--------

Result of `nixpkgs-review pr 123384` at fd4764f7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- lfe_1_2

  5 packages built successfully:

- elixir_ls
- erlang-ls
- lfe (lfe_1_3)
- rebar3
- relxExe
