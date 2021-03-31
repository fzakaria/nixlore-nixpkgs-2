From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-md2man: switch to buildGoModule
Date: Wed, 31 Mar 2021 08:20:33 +0000
Message-ID: <118124.c810876192@nixpkgs.nixlore.dev>
In-Reply-To: <118124@nixpkgs.nixlore.dev>
References: <118124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118124#issuecomment-810876192
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118124` at 8eb8bbd8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages marked as broken and skipped:

- linuxPackages-libre.oci-seccomp-bpf-hook
- linuxPackages.oci-seccomp-bpf-hook
- linuxPackages_5_10.oci-seccomp-bpf-hook
- linuxPackages_5_11.oci-seccomp-bpf-hook
- linuxPackages_5_4.oci-seccomp-bpf-hook
- linuxPackages_hardened.oci-seccomp-bpf-hook
- linuxPackages_latest-libre.oci-seccomp-bpf-hook
- linuxPackages_latest.oci-seccomp-bpf-hook
- linuxPackages_latest_hardened.oci-seccomp-bpf-hook
- linuxPackages_latest_xen_dom0.oci-seccomp-bpf-hook
- ...

  1 package failed to build:

- dydisnix <https://gist.github.com/db2356ed1afca71d7509a97910a54214>

  29 packages built successfully:

- brillo
- buildah
- buildah-unwrapped
- charliecloud
- containerd
- cri-o
- crun
- disnix
- disnixos
- docker (docker-edge ,docker_20_10)
- docker-gc
- dysnomia
- go-md2man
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
- teensy-loader-cli
- umoci
- vgrep
- zfs-prune-snapshots

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 118124` at 8eb8bbd8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxPackages-libre.oci-seccomp-bpf-hook
- linuxPackages_latest-libre.oci-seccomp-bpf-hook

  1 package failed to build:

- dydisnix <https://gist.github.com/2254be2b6fce149e7d94ebd81b4d682e>

  1 package skipped due to time constraints:

- qmk_firmware

  43 packages built successfully:

- brillo
- buildah
- buildah-unwrapped
- charliecloud
- containerd
- cri-o
- crun
- disnix
- disnixos
- docker (docker-edge ,docker_20_10)
- docker-gc
- dysnomia
- go-md2man
- grype
- hercules-ci-agent
- k3s
- linuxPackages.oci-seccomp-bpf-hook (linuxPackages_5_4.oci-seccomp-bpf-hook)
- linuxPackages_5_10.oci-seccomp-bpf-hook
- linuxPackages_5_11.oci-seccomp-bpf-hook (linuxPackages_latest.oci-seccomp-bpf-hook)
- linuxPackages_hardened.oci-seccomp-bpf-hook
- linuxPackages_latest_hardened.oci-seccomp-bpf-hook
- linuxPackages_latest_xen_dom0.oci-seccomp-bpf-hook
- linuxPackages_latest_xen_dom0_hardened.oci-seccomp-bpf-hook
- linuxPackages_lqx.oci-seccomp-bpf-hook
- linuxPackages_testing_bcachefs.oci-seccomp-bpf-hook
- linuxPackages_xen_dom0.oci-seccomp-bpf-hook
- linuxPackages_xen_dom0_hardened.oci-seccomp-bpf-hook
- linuxPackages_zen.oci-seccomp-bpf-hook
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
- teensy-loader-cli
- umoci
- vgrep
- zfs-prune-snapshots

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
