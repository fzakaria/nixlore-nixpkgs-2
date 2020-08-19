From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: 450.57 -> 450.66
Date: Wed, 19 Aug 2020 23:46:12 +0000
Message-ID: <95799.r471036688@nixpkgs.nixlore.dev>
In-Reply-To: <95799@nixpkgs.nixlore.dev>
References: <95799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95799#pullrequestreview-471036688
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM
failures are broken on master branch

```
https://github.com/NixOS/nixpkgs/pull/95799
4 packages marked as broken and skipped:
linuxPackages_hardkernel_4_14.nvidia_x11 linuxPackages_hardkernel_4_14.nvidia_x11_beta linuxPackages_hardkernel_latest.nvidia_x11 linuxPackages_hardkernel_latest.nvidia_x11_beta

5 packages failed to build:
haskellPackages.cuda linuxPackages-libre.nvidia_x11 linuxPackages_latest-libre.nvidia_x11 python27Packages.cupy python37Packages.tensorflowWithCuda

24 packages built:
bumblebee geekbench linuxPackages.nvidia_x11 linuxPackages_4_14.nvidia_x11 linuxPackages_4_19.nvidia_x11 linuxPackages_4_4.nvidia_x11 linuxPackages_4_9.nvidia_x11 linuxPackages_5_7.nvidia_x11 linuxPackages_hardened.nvidia_x11 linuxPackages_latest_hardened.nvidia_x11 linuxPackages_latest_xen_dom0.nvidia_x11 linuxPackages_latest_xen_dom0_hardened.nvidia_x11 linuxPackages_testing_bcachefs.nvidia_x11 linuxPackages_xen_dom0.nvidia_x11 linuxPackages_xen_dom0_hardened.nvidia_x11 linuxPackages_zen.nvidia_x11 nvtop primus psensor python27Packages.TheanoWithCuda python37Packages.TheanoWithCuda python37Packages.cupy python38Packages.TheanoWithCuda python38Packages.cupy
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
