From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] treewide: buildFlagsArray -> ldflags
Date: Sat, 21 Aug 2021 10:35:12 +0000
Message-ID: <135041.c903096797@nixpkgs.nixlore.dev>
In-Reply-To: <135041@nixpkgs.nixlore.dev>
References: <135041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135041#issuecomment-903096797
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135041` at c2995424 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  19 packages built successfully:

- assh
- dgoss
- dockle
- drone-cli
- envdir
- gitleaks
- golangci-lint
- goss
- grype
- kiterunner
- kube3d
- noti
- safe
- starboard
- starboard-octant-plugin
- telegraf
- teler
- ticker
- trivy

  1 suggestion:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/go-packages/generic/default.nix:253:5:
```
    |
253 |     meta = {
    |     ^
```
--------

Result of `nixpkgs-review pr 135041` at c2995424 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  20 packages built successfully:

- assh
- dgoss
- dockle
- drone-cli
- envdir
- gitleaks
- golangci-lint
- goss
- grype
- kiterunner
- kube3d
- noti
- safe
- starboard
- starboard-octant-plugin
- telegraf
- teler
- ticker
- trivy
- vimPlugins.vim-go

  1 suggestion:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/go-packages/generic/default.nix:253:5:
```
    |
253 |     meta = {
    |     ^
```
