From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-buildx: 0.6.0 -> 0.6.1
Date: Sat, 31 Jul 2021 11:35:33 +0000
Message-ID: <132210.c890334906@nixpkgs.nixlore.dev>
In-Reply-To: <132210@nixpkgs.nixlore.dev>
References: <132210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132210#issuecomment-890334906
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132210` at a2e60292 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Near pkgs/development/go-modules/generic/default.nix:223:5:
```
    |
223 |     installPhase = args.installPhase or ''
    |     ^
```
--------

Result of `nixpkgs-review pr 132210` at a2e60292 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Near pkgs/development/go-modules/generic/default.nix:223:5:
```
    |
223 |     installPhase = args.installPhase or ''
    |     ^
```
