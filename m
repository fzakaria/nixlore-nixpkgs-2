From: "deinferno" <deinferno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware-workstation: 16.2.3 -> 17.0.0 and support macOS guests
Date: Thu, 24 Nov 2022 09:55:59 +0000
Message-ID: <200664.c1326212959@nixpkgs.nixlore.dev>
In-Reply-To: <200664@nixpkgs.nixlore.dev>
References: <200664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200664#issuecomment-1326212959
X-GitHub-Login: deinferno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 200664` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.vmware
- linuxKernel.packages.linux_4_14_hardened.vmware
- linuxKernel.packages.linux_4_19_hardened.vmware
- linuxPackages_4_14_hardened.vmware
- linuxPackages_4_19_hardened.vmware
- linuxPackages_hardkernel_latest.vmware

  17 packages built:

- linuxKernel.packages.linux_4_14.vmware
- linuxKernel.packages.linux_4_19.vmware
- linuxKernel.packages.linux_5_10.vmware
- linuxPackages_5_10_hardened.vmware (linuxKernel.packages.linux_5_10_hardened.vmware)
- linuxPackages.vmware (linuxKernel.packages.linux_5_15.vmware)
- linuxPackages_hardened.vmware (linuxPackages_5_15_hardened.vmware)
- linuxKernel.packages.linux_5_4.vmware
- linuxPackages_latest.vmware (linuxKernel.packages.linux_6_0.vmware)
- linuxKernel.packages.linux_6_0_hardened.vmware
- linuxPackages_latest-libre.vmware (linuxKernel.packages.linux_latest_libre.vmware)
- linuxPackages-libre.vmware (linuxKernel.packages.linux_libre.vmware)
- linuxPackages_lqx.vmware (linuxKernel.packages.linux_lqx.vmware)
- linuxPackages_testing_bcachefs.vmware (linuxKernel.packages.linux_testing_bcachefs.vmware)
- linuxPackages_xanmod.vmware (linuxKernel.packages.linux_xanmod.vmware)
- linuxPackages_xanmod_latest.vmware (linuxKernel.packages.linux_xanmod_latest.vmware ,linuxPackages_xanmod_stable.vmware)
- linuxPackages_zen.vmware (linuxKernel.packages.linux_zen.vmware)
- vmware-workstation
