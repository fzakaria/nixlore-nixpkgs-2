From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] podman packages: add phase hooks
Date: Wed, 31 Mar 2021 08:02:37 +0000
Message-ID: <118123.c810864302@nixpkgs.nixlore.dev>
In-Reply-To: <118123@nixpkgs.nixlore.dev>
References: <118123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118123#issuecomment-810864302
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118123` at eb90c764 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- dydisnix <https://gist.github.com/dbd17572989b42109e0a516bffa88b11>

  24 packages built successfully:

- buildah
- buildah-unwrapped
- charliecloud
- conmon
- cri-o
- cri-o-unwrapped
- cri-tools
- disnix
- disnixos
- docker (docker-edge ,docker_20_10)
- docker-gc
- dysnomia
- grype
- hercules-ci-agent
- k3s
- nix-prefetch-docker
- out-of-tree
- pipework
- podman
- podman-unwrapped
- python38Packages.jupyter-repo2docker
- python39Packages.jupyter-repo2docker
- runc
- skopeo

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/virtualization/podman/default.nix:29:5:
```
   |
29 |     ./remove-unconfigured-runtime-warn.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/tools/buildah/default.nix:29:5:
```
   |
29 |     ../../../applications/virtualization/podman/remove-unconfigured-runtime-warn.patch
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 118123` at eb90c764 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- dydisnix <https://gist.github.com/516fe35f401ab917d3bedf0769396377>

  26 packages built successfully:

- buildah
- buildah-unwrapped
- charliecloud
- conmon
- cri-o
- cri-o-unwrapped
- cri-tools
- disnix
- disnixos
- docker (docker-edge ,docker_20_10)
- docker-gc
- dysnomia
- grype
- hercules-ci-agent
- k3s
- nix-prefetch-docker
- nvidia-docker
- nvidia-podman
- out-of-tree
- pipework
- podman
- podman-unwrapped
- python38Packages.jupyter-repo2docker
- python39Packages.jupyter-repo2docker
- runc
- skopeo

  3 suggestions:

- warning: unused-argument

Unused argument: `apparmor-parser`.
Near pkgs/applications/virtualization/runc/default.nix:9:3:
```
  |
9 | , apparmor-parser
  |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/tools/buildah/default.nix:29:5:
```
   |
29 |     ../../../applications/virtualization/podman/remove-unconfigured-runtime-warn.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/virtualization/podman/default.nix:29:5:
```
   |
29 |     ./remove-unconfigured-runtime-warn.patch
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
