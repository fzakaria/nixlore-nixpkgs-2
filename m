From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liburcu: 0.12.2 -> 0.13.0
Date: Sun, 15 Aug 2021 11:24:06 +0000
Message-ID: <134049.c899035634@nixpkgs.nixlore.dev>
In-Reply-To: <134049@nixpkgs.nixlore.dev>
References: <134049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134049#issuecomment-899035634
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134049` at eea9d67b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages failed to build:

- appgate-sdp <https://gist.github.com/fae0a77ae8a10bcecbb9fb089163fca3>
- aws-workspaces <https://gist.github.com/40dad267d03134430751960f193b86c0>
- codeql <https://gist.github.com/03ead9970a7bedbc9e44dc65aae6221e>
- coreclr <https://gist.github.com/28e90b53c7b7423266fc55e10b75a37b>
- github-runner <https://gist.github.com/1facee75d3b42a833506f06fe3d0fe55>
- libcamera <https://gist.github.com/1191ee54e35d73751c549bc807f54ab5>
- lttng-tools <https://gist.github.com/e8bb09f15f85dc7bbfaf99906b3b9c29>
- lttng-ust <https://gist.github.com/42560d3235ad9bf348ce2855b4658503>
- osu-lazer <https://gist.github.com/5f4beada738a28c0446fcde949c49184>
- powershell <https://gist.github.com/f7c99d20a302da8ab5130d38cb9cbf03>
- vscode-extensions.ms-python.python <https://gist.github.com/edb1c14987ff2f194461ba98b89f937f>
- vscode-extensions.ms-vsliveshare.vsliveshare <https://gist.github.com/6a7f9195caef7187856e2ca83f7497f0>

  7 packages skipped due to time constraints:

- bareos
- ceph (ceph-dev)
- ceph-client
- ceph-csi
- libceph
- qemu_full
- sambaFull (samba4Full)

  16 packages built successfully:

- bcachefs-tools
- glusterfs
- knot-dns
- knot-resolver
- liburcu
- libvmi
- multipath-tools
- netsniff-ng
- nfs-ganesha
- ntirpc
- qemu_xen (qemu_xen_4_10)
- qemu_xen-light (qemu_xen_4_10-light)
- qubes-core-vchan-xen
- xen (xenPackages.xen-vanilla ,xenPackages.xen_4_10-vanilla ,xen_4_10)
- xen-light (xenPackages.xen-light ,xenPackages.xen_4_10-light ,xen_4_10-light)
- xen-slim (xenPackages.xen-slim ,xenPackages.xen_4_10-slim ,xen_4_10-slim)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 134049` at eea9d67b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- libvmi
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light
- qubes-core-vchan-xen

  4 packages failed to build:

- appgate-sdp <https://gist.github.com/49e47c4277a2abdef6c617ea80b2ec36>
- lttng-tools <https://gist.github.com/5391ad6894b5ae993b3251f82d822ebc>
- lttng-ust <https://gist.github.com/35b578a1dd57f6aee1aba44d549b3b3b>
- powershell <https://gist.github.com/7858f158b0193086d055543ac562ded2>

  6 packages skipped due to time constraints:

- bareos
- ceph (ceph-dev)
- ceph-client
- ceph-csi
- libceph
- qemu_full

  8 packages built successfully:

- glusterfs
- knot-dns
- knot-resolver
- liburcu
- multipath-tools
- netsniff-ng
- nfs-ganesha
- ntirpc

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
