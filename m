From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust-analyzer: 2021-02-08 -> 2021-02-15
Date: Mon, 15 Feb 2021 15:02:31 +0000
Message-ID: <113204.c779277705@nixpkgs.nixlore.dev>
In-Reply-To: <113204@nixpkgs.nixlore.dev>
References: <113204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113204#issuecomment-779277705
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113204` at f7c25683 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- tests.nixos-functions.nixos-test

  1 package failed to build:

- netlify-cli <https://gist.github.com/678e2d680f7d786dd79a1ba71ddccd9a>

  23 packages built:

- antora <https://gist.github.com/8ca425cffcca1c8cf5d2c5d47853046e>
- castnow <https://gist.github.com/cc94cdc2ac45c9f21353d93ca6005901>
- create-cycle-app <https://gist.github.com/f5ad040a07a988b6748cd7ffe5d9a4db>
- epgstation <https://gist.github.com/4969de57143780200eb45f1a876b210f>
- etcher <https://gist.github.com/2c449d5403f320dabd919d5224729ed0>
- gtop <https://gist.github.com/0b6f6fd3af8324de90b8d4d0e0dcf27f>
- joplin <https://gist.github.com/dd6cd935dfaf13a566c09b47aa1a737f>
- mastodon-bot <https://gist.github.com/360af5d7b435b2e5e8133aa88db8269f>
- mirakurun <https://gist.github.com/02b7d9982e135ab2b52768dc4c3cf9c0>
- parity-ui <https://gist.github.com/f4341a966aaf2a4bcffcfb4712b1e546>
- pm2 <https://gist.github.com/0283803dd27f119409aa2159558c238f>
- postcss-cli <https://gist.github.com/4b166342ea83a271f12cda828ac55c6d>
- redoc-cli <https://gist.github.com/34ab14c3d13432c9d2c58ffa1b667dd3>
- rust-analyzer
- rust-analyzer-unwrapped <https://gist.github.com/5301a9c5f047e11a69c5a25387cb7b7b>
- slack <https://gist.github.com/2876258b8b1f14cc0282f8e5ad7a39fa>
- teleprompter <https://gist.github.com/c4b9cf4427abcb20214a5a0ad6290645>
- thelounge <https://gist.github.com/b60c626747b951eb56109108658071ce>
- vimPlugins.coc-prettier <https://gist.github.com/81fa0f7570cd9037e27335ccc419db23>
- vimPlugins.coc-stylelint <https://gist.github.com/19e3b4ec766aa1468b2dbb8c71e5fecf>
- vimPlugins.coc-vetur <https://gist.github.com/33d908d5dc5c392b9809fa464d89d63b>
- vscode-extensions.matklad.rust-analyzer <https://gist.github.com/bdc8d9ccb55321027438e525988cf82c>
- vscode-extensions.ms-python.vscode-pylance <https://gist.github.com/88b8ae3f43d0ff8d98176a401e07646e>

  15 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:105107:5:
```
       |
105107 |     meta = {
       |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:61930:5:
```
      |
61930 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:66530:5:
```
      |
66530 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:70785:5:
```
      |
70785 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:80721:5:
```
      |
80721 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:83788:5:
```
      |
83788 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:88325:5:
```
      |
88325 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:88808:5:
```
      |
88808 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:90918:5:
```
      |
90918 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:95952:5:
```
      |
95952 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:96118:5:
```
      |
96118 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:97388:5:
```
      |
97388 |     meta = {
      |     ^
```
- warning: unused-argument

Unused argument: `lib`.
Near pkgs/development/node-packages/node-packages.nix:3:54:
```
  |
3 | {nodeEnv, fetchurl, fetchgit, nix-gitignore, stdenv, lib, globalBuildInputs ? []}:
  |                                                      ^
```
- warning: unused-argument

Unused argument: `nix-gitignore`.
Near pkgs/development/node-packages/node-packages.nix:3:31:
```
  |
3 | {nodeEnv, fetchurl, fetchgit, nix-gitignore, stdenv, lib, globalBuildInputs ? []}:
  |                               ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/node-packages/node-packages.nix:3:46:
```
  |
3 | {nodeEnv, fetchurl, fetchgit, nix-gitignore, stdenv, lib, globalBuildInputs ? []}:
  |                                              ^
```
