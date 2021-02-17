From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iosevka: 4.5.0 -> 5.0.2
Date: Wed, 17 Feb 2021 19:36:17 +0000
Message-ID: <113484.c780800561@nixpkgs.nixlore.dev>
In-Reply-To: <113484@nixpkgs.nixlore.dev>
References: <113484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113484#issuecomment-780800561
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113484` at 003db7f3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- image_optim

  1 package failed to build:

- netlify-cli <https://gist.github.com/9610d41416d3f1b59a6bf1fe555de29e>

  14 packages built:

- create-cycle-app <https://gist.github.com/391d9e668619d4f8bd770b0083829ee4>
- emojione <https://gist.github.com/f779637768dd94eaa0ac62155153260d>
- epgstation <https://gist.github.com/34f253d5d1d2824cf17e1208ab8a8a5e>
- gtop <https://gist.github.com/69f31d9e96d002d3db63b5ea84dab0c5>
- joplin <https://gist.github.com/7a0571c9c8f902e32c722605d11fedd9>
- mastodon-bot <https://gist.github.com/ca6e55f736b7e55f8c8f1af79c775eb0>
- mirakurun <https://gist.github.com/0bae4a989209b734664ff923ad67ce35>
- pm2 <https://gist.github.com/28886478096ed95e0bdff9c541f39d2a>
- redoc-cli <https://gist.github.com/8b908b644fa31f0953b0250ad915340e>
- vimPlugins.coc-prettier <https://gist.github.com/47bdd1b5963d0966c210c1bfd68bfbb1>
- vimPlugins.coc-stylelint <https://gist.github.com/dbdff1aeb1b3c587e2e469d528b936ac>
- vimPlugins.coc-vetur <https://gist.github.com/c0bd0f74539789e35fc9a68d2c162916>
- vscode-extensions.matklad.rust-analyzer <https://gist.github.com/41af0e36f5885f246c0b938f79e36e2a>
- vscode-extensions.ms-python.vscode-pylance <https://gist.github.com/3ea6ac3f1a5f3dcaedba6ebd92ead402>

  11 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:70918:5:
```
      |
70918 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:80853:5:
```
      |
80853 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:83919:5:
```
      |
83919 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:88461:5:
```
      |
88461 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:88944:5:
```
      |
88944 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:91058:5:
```
      |
91058 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:96092:5:
```
      |
96092 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:97527:5:
```
      |
97527 |     meta = {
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
