From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tini: don't explicitly depend on glibc
Date: Fri, 11 Jun 2021 09:14:26 +0000
Message-ID: <126568.c859419268@nixpkgs.nixlore.dev>
In-Reply-To: <126568@nixpkgs.nixlore.dev>
References: <126568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126568#issuecomment-859419268
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126568` at 9c40b6f3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built successfully:

- charliecloud
- docker (docker-edge ,docker_20_10)
- docker-gc
- fn-cli
- grype
- out-of-tree
- pipework
- python38Packages.jupyter-repo2docker
- python39Packages.jupyter-repo2docker
- tini

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/virtualization/tini/default.nix:20:3:
```
   |
20 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 126568` at 9c40b6f3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages built successfully:

- charliecloud
- docker (docker-edge ,docker_20_10)
- docker-gc
- fn-cli
- grype
- nvidia-docker
- out-of-tree
- pipework
- python38Packages.jupyter-repo2docker
- python39Packages.jupyter-repo2docker
- tini

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/virtualization/tini/default.nix:20:3:
```
   |
20 |   meta = with lib; {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild`.

Near pkgs/development/go-packages/generic/default.nix:141:5:
```
    |
141 |     buildPhase = args.buildPhase or ''
    |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/go-packages/generic/default.nix:219:5:
```
    |
219 |     installPhase = args.installPhase or ''
    |     ^
```
