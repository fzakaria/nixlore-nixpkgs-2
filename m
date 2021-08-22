From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-buildx: 0.6.1 -> 0.6.2
Date: Sun, 22 Aug 2021 22:10:44 +0000
Message-ID: <135120.c903337630@nixpkgs.nixlore.dev>
In-Reply-To: <135120@nixpkgs.nixlore.dev>
References: <135120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135120#issuecomment-903337630
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135120` at 6745446b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages built successfully:

- charliecloud
- docker (docker-edge ,docker_20_10)
- docker-buildx
- docker-client
- docker-gc
- fn-cli
- grype
- out-of-tree
- pipework
- python38Packages.jupyter-repo2docker
- python39Packages.jupyter-repo2docker

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/go-modules/generic/default.nix:246:5:
```
    |
246 |     installPhase = args.installPhase or ''
    |     ^
```
--------

Result of `nixpkgs-review pr 135120` at 6745446b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built successfully:

- charliecloud
- docker (docker-edge ,docker_20_10)
- docker-buildx
- docker-client
- docker-gc
- fn-cli
- grype
- nvidia-docker
- out-of-tree
- pipework
- python38Packages.jupyter-repo2docker
- python39Packages.jupyter-repo2docker

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/go-modules/generic/default.nix:246:5:
```
    |
246 |     installPhase = args.installPhase or ''
    |     ^
```
