From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timetrap: add shell completions
Date: Sun, 03 Sep 2023 19:49:22 +0000
Message-ID: <252783.c1704386911@nixpkgs.nixlore.dev>
In-Reply-To: <252783@nixpkgs.nixlore.dev>
References: <252783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252783#issuecomment-1704386911
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 252783` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.prl-tools
- linuxPackages_hardkernel_latest.prl-tools

  3 packages failed to build:

- linuxPackages_latest.prl-tools (linuxKernel.packages.linux_6_5.prl-tools)
- linuxPackages_latest-libre.prl-tools (linuxKernel.packages.linux_latest_libre.prl-tools)
- linuxPackages_testing_bcachefs.prl-tools (linuxKernel.packages.linux_testing_bcachefs.prl-tools)

  20 packages built:

- linuxKernel.packages.linux_4_14.prl-tools
- linuxPackages_4_14_hardened.prl-tools (linuxKernel.packages.linux_4_14_hardened.prl-tools)
- linuxKernel.packages.linux_4_19.prl-tools
- linuxPackages_4_19_hardened.prl-tools (linuxKernel.packages.linux_4_19_hardened.prl-tools)
- linuxKernel.packages.linux_5_10.prl-tools
- linuxPackages_5_10_hardened.prl-tools (linuxKernel.packages.linux_5_10_hardened.prl-tools)
- linuxKernel.packages.linux_5_15.prl-tools
- linuxPackages_5_15_hardened.prl-tools (linuxKernel.packages.linux_5_15_hardened.prl-tools)
- linuxKernel.packages.linux_5_4.prl-tools
- linuxPackages_5_4_hardened.prl-tools (linuxKernel.packages.linux_5_4_hardened.prl-tools)
- linuxPackages.prl-tools (linuxKernel.packages.linux_6_1.prl-tools)
- linuxPackages_hardened.prl-tools (linuxPackages_6_1_hardened.prl-tools)
- linuxKernel.packages.linux_6_4.prl-tools
- linuxPackages_6_4_hardened.prl-tools (linuxKernel.packages.linux_6_4_hardened.prl-tools)
- linuxPackages-libre.prl-tools (linuxKernel.packages.linux_libre.prl-tools)
- linuxPackages_lqx.prl-tools (linuxKernel.packages.linux_lqx.prl-tools)
- linuxPackages_xanmod.prl-tools (linuxKernel.packages.linux_xanmod.prl-tools)
- linuxPackages_xanmod_latest.prl-tools (linuxKernel.packages.linux_xanmod_latest.prl-tools ,linuxPackages_xanmod_stable.prl-tools)
- linuxPackages_zen.prl-tools (linuxKernel.packages.linux_zen.prl-tools)
- timetrap

Error log:
<pre>error: builder for '/nix/store/96hxps6g8a2jl32w4wkb80jmb0x635fi-prl-tools-19.0.0-54570.drv' failed with exit code 2;
       last 10 log lines:
       >                  from /build/prl-tools-build/kmods/prl_fs/SharedFolders/Guest/Linux/prl_fs/inode.c:12:
       > /nix/store/p8sfdxfv8a8vhgmi4ymbjyil56y4czgr-linux-6.4.14-dev/lib/modules/6.4.14/source/include/linux/list.h:988:54: note: expected 'struct hlist_node *' but argument is of type 'struct hlist_bl_node *'
       >   988 | static inline void hlist_add_fake(struct hlist_node *n)
       >       |                                   ~~~~~~~~~~~~~~~~~~~^
       > cc1: some warnings being treated as errors
       > make[3]: *** [/nix/store/p8sfdxfv8a8vhgmi4ymbjyil56y4czgr-linux-6.4.14-dev/lib/modules/6.4.14/source/scripts/Makefile.build:252: /build/prl-tools-build/kmods/prl_fs/SharedFolders/Guest/Linux/prl_fs/inode.o] Error 1
       > make[2]: *** [/nix/store/p8sfdxfv8a8vhgmi4ymbjyil56y4czgr-linux-6.4.14-dev/lib/modules/6.4.14/source/Makefile:2032: /build/prl-tools-build/kmods/prl_fs/SharedFolders/Guest/Linux/prl_fs] Error 2
       > make[1]: *** [Makefile:36: all] Error 2
       > make[1]: Leaving directory '/build/prl-tools-build/kmods/prl_fs/SharedFolders/Guest/Linux/prl_fs'
       > make: *** [Makefile.kmods:50: compile] Error 2
       For full logs, run 'nix log /nix/store/96hxps6g8a2jl32w4wkb80jmb0x635fi-prl-tools-19.0.0-54570.drv'.
error: builder for '/nix/store/90f0z0hqv2z04bk4h03zzvycal9av8cx-prl-tools-19.0.0-54570.drv' failed with exit code 2;
       last 10 log lines:
       > /nix/store/bcg1ljn6qmrfs1x8qi9qbjsxzyhrgxiy-linux-6.5.1-dev/lib/modules/6.5.1/source/include/linux/mm.h:2430:6: note: declared here
       >  2430 | long get_user_pages(unsigned long start, unsigned long nr_pages,
       >       |      ^~~~~~~~~~~~~~
       > make[4]: *** [/nix/store/bcg1ljn6qmrfs1x8qi9qbjsxzyhrgxiy-linux-6.5.1-dev/lib/modules/6.5.1/source/scripts/Makefile.build:243: /build/prl-tools-build/kmods/prl_tg/Toolgate/Guest/Linux/prl_tg/prltg_call.o] Error 1
       > make[3]: *** [/nix/store/bcg1ljn6qmrfs1x8qi9qbjsxzyhrgxiy-linux-6.5.1-dev/lib/modules/6.5.1/source/Makefile:2032: /build/prl-tools-build/kmods/prl_tg/Toolgate/Guest/Linux/prl_tg] Error 2
       > make[2]: *** [/nix/store/bcg1ljn6qmrfs1x8qi9qbjsxzyhrgxiy-linux-6.5.1-dev/lib/modules/6.5.1/source/Makefile:234: __sub-make] Error 2
       > make[2]: Leaving directory '/nix/store/bcg1ljn6qmrfs1x8qi9qbjsxzyhrgxiy-linux-6.5.1-dev/lib/modules/6.5.1/build'
       > make[1]: *** [Makefile:44: prl_tg] Error 2
       > make[1]: Leaving directory '/build/prl-tools-build/kmods/prl_tg/Toolgate/Guest/Linux/prl_tg'
       > make: *** [Makefile.kmods:48: compile] Error 2
       For full logs, run 'nix log /nix/store/90f0z0hqv2z04bk4h03zzvycal9av8cx-prl-tools-19.0.0-54570.drv'.
error: builder for '/nix/store/d0bla2zzkrsbrldzq58g6xpzfv251m2c-prl-tools-19.0.0-54570.drv' failed with exit code 2;
       last 10 log lines:
       > /nix/store/k8m0jql337cmp3m8dp1cni3k8zgwm6vy-linux-6.5.1-dev/lib/modules/6.5.1-gnu/source/include/linux/mm.h:2430:6: note: declared here
       >  2430 | long get_user_pages(unsigned long start, unsigned long nr_pages,
       >       |      ^~~~~~~~~~~~~~
       > make[4]: *** [/nix/store/k8m0jql337cmp3m8dp1cni3k8zgwm6vy-linux-6.5.1-dev/lib/modules/6.5.1-gnu/source/scripts/Makefile.build:243: /build/prl-tools-build/kmods/prl_tg/Toolgate/Guest/Linux/prl_tg/prltg_call.o] Error 1
       > make[3]: *** [/nix/store/k8m0jql337cmp3m8dp1cni3k8zgwm6vy-linux-6.5.1-dev/lib/modules/6.5.1-gnu/source/Makefile:2032: /build/prl-tools-build/kmods/prl_tg/Toolgate/Guest/Linux/prl_tg] Error 2
       > make[2]: *** [/nix/store/k8m0jql337cmp3m8dp1cni3k8zgwm6vy-linux-6.5.1-dev/lib/modules/6.5.1-gnu/source/Makefile:234: __sub-make] Error 2
       > make[2]: Leaving directory '/nix/store/k8m0jql337cmp3m8dp1cni3k8zgwm6vy-linux-6.5.1-dev/lib/modules/6.5.1-gnu/build'
       > make[1]: *** [Makefile:44: prl_tg] Error 2
       > make[1]: Leaving directory '/build/prl-tools-build/kmods/prl_tg/Toolgate/Guest/Linux/prl_tg'
       > make: *** [Makefile.kmods:48: compile] Error 2
       For full logs, run 'nix log /nix/store/d0bla2zzkrsbrldzq58g6xpzfv251m2c-prl-tools-19.0.0-54570.drv'.
error: 3 dependencies of derivation '/nix/store/ncixmjz66hxm6a15jfg48kxs31b1m3vn-review-shell.drv' failed to build
