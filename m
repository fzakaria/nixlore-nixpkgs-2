From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] nvidia-x11: 455.38 -> 460.67
Date: Sun, 25 Apr 2021 23:14:19 +0000
Message-ID: <120655.c826405657@nixpkgs.nixlore.dev>
In-Reply-To: <120655@nixpkgs.nixlore.dev>
References: <120655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120655#issuecomment-826405657
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120655` at 0be02ffe run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.nvidia_x11
- linuxPackages_hardkernel_4_14.nvidia_x11_beta
- linuxPackages_hardkernel_latest.nvidia_x11
- linuxPackages_hardkernel_latest.nvidia_x11_beta

  1 package failed to build:

- linuxPackages_latest-libre.nvidia_x11 <https://gist.github.com/e5ea6a4d21d9f955bd629bffde42e237> (linuxPackages_latest-libre.nvidia_x11_beta)

  10 packages skipped due to time constraints:

- nvtop
- python27Packages.TheanoWithCuda
- python27Packages.cupy
- python37Packages.TheanoWithCuda
- python37Packages.cupy
- python37Packages.pytorch-bin
- python37Packages.tensorflowWithCuda
- python38Packages.TheanoWithCuda
- python38Packages.cupy
- python38Packages.pytorch-bin

  20 packages built successfully:

- bumblebee
- geekbench
- linuxPackages-libre.nvidia_x11 (linuxPackages-libre.nvidia_x11_beta)
- linuxPackages.nvidia_x11 (linuxPackages.nvidia_x11_beta ,linuxPackages_5_4.nvidia_x11 ,linuxPackages_5_4.nvidia_x11_beta)
- linuxPackages_4_14.nvidia_x11 (linuxPackages_4_14.nvidia_x11_beta)
- linuxPackages_4_19.nvidia_x11 (linuxPackages_4_19.nvidia_x11_beta)
- linuxPackages_4_4.nvidia_x11 (linuxPackages_4_4.nvidia_x11_beta)
- linuxPackages_4_9.nvidia_x11 (linuxPackages_4_9.nvidia_x11_beta)
- linuxPackages_5_10.nvidia_x11 (linuxPackages_5_10.nvidia_x11_beta)
- linuxPackages_5_11.nvidia_x11 (linuxPackages_5_11.nvidia_x11_beta ,linuxPackages_latest.nvidia_x11 ,linuxPackages_latest.nvidia_x11_beta)
- linuxPackages_hardened.nvidia_x11 (linuxPackages_hardened.nvidia_x11_beta)
- linuxPackages_latest_hardened.nvidia_x11 (linuxPackages_latest_hardened.nvidia_x11_beta)
- linuxPackages_latest_xen_dom0.nvidia_x11 (linuxPackages_latest_xen_dom0.nvidia_x11_beta)
- linuxPackages_latest_xen_dom0_hardened.nvidia_x11 (linuxPackages_latest_xen_dom0_hardened.nvidia_x11_beta)
- linuxPackages_testing_bcachefs.nvidia_x11 (linuxPackages_testing_bcachefs.nvidia_x11_beta)
- linuxPackages_xen_dom0.nvidia_x11 (linuxPackages_xen_dom0.nvidia_x11_beta)
- linuxPackages_xen_dom0_hardened.nvidia_x11 (linuxPackages_xen_dom0_hardened.nvidia_x11_beta)
- linuxPackages_zen.nvidia_x11 (linuxPackages_zen.nvidia_x11_beta)
- primus
- psensor

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
