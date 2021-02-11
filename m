From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod: init at 5.11.10
Date: Thu, 11 Feb 2021 05:54:27 +0000
Message-ID: <112715.c777218905@nixpkgs.nixlore.dev>
In-Reply-To: <112715@nixpkgs.nixlore.dev>
References: <112715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112715#issuecomment-777218905
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112715` at 2f60b3be run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- linuxPackages_xanmod.evdi
- linuxPackages_xanmod.lttng-modules
- linuxPackages_xanmod.oci-seccomp-bpf-hook
- linuxPackages_xanmod.r8125
- linuxPackages_xanmod.rtl8723bs
- linuxPackages_xanmod.sch_cake

  35 packages failed to build:

- linuxPackages_xanmod.acpi_call
- linuxPackages_xanmod.akvcam
- linuxPackages_xanmod.anbox
- linuxPackages_xanmod.batman_adv
- linuxPackages_xanmod.bcc
- linuxPackages_xanmod.can-isotp
- linuxPackages_xanmod.cryptodev
- linuxPackages_xanmod.ddcci-driver
- linuxPackages_xanmod.digimend
- linuxPackages_xanmod.dpdk
- linuxPackages_xanmod.ena
- linuxPackages_xanmod.fwts-efi-runtime
- linuxPackages_xanmod.gcadapter-oc-kmod
- linuxPackages_xanmod.jool
- linux_xanmod <https://gist.github.com/16ac62aa9cd6cc5f54b52b7fc86b03bc> (linuxPackages_xanmod.kernel)
- linuxPackages_xanmod.mba6x_bl
- linuxPackages_xanmod.mwprocapture
- linuxPackages_xanmod.mxu11x0
- linuxPackages_xanmod.netatop
- linuxPackages_xanmod.openafs (linuxPackages_xanmod.openafs_1_8)
- linuxPackages_xanmod.openafs_1_9
- linuxPackages_xanmod.openrazer
- linuxPackages_xanmod.r8168
- linuxPackages_xanmod.rtl8192eu
- linuxPackages_xanmod.rtl8812au
- linuxPackages_xanmod.rtl8821ce
- linuxPackages_xanmod.rtl8821cu
- linuxPackages_xanmod.rtl88x2bu
- linuxPackages_xanmod.rtlwifi_new
- linuxPackages_xanmod.systemtap
- linuxPackages_xanmod.tuxedo-keyboard
- linuxPackages_xanmod.v4l2loopback
- linuxPackages_xanmod.vhba
- linuxPackages_xanmod.xpadneo
- linuxPackages_xanmod.zfs (linuxPackages_xanmod.zfsStable ,linuxPackages_xanmod.zfsUnstable)

  7 packages built:

- linuxPackages_xanmod.cpupower <https://gist.github.com/f149866c3f4ac9e62e8eb53b08fc3fea>
- linuxPackages_xanmod.hyperv-daemons <https://gist.github.com/2eeb79091a0b616694936c10a78172b2>
- linuxPackages_xanmod.odp-dpdk
- linuxPackages_xanmod.perf <https://gist.github.com/a2b21ad466fc299a34c134e3c1c40281>
- linuxPackages_xanmod.stdenv
- linuxPackages_xanmod.tmon <https://gist.github.com/be0c7fbc63fbbc4dd287aedef7d15226>
- linuxPackages_xanmod.usbip <https://gist.github.com/4cd07df10d2705b55454fbc57ad245d6>

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

`patches` should be a list.
Near pkgs/top-level/all-packages.nix:21009:5:
```
      |
21009 |     patches = config."2bwm".patches or [];
      |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

`patches` should be a list.
Near pkgs/top-level/all-packages.nix:21715:5:
```
      |
21715 |     patches = config.evilwm.patches or [];
      |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

`patches` should be a list.
Near pkgs/top-level/all-packages.nix:821:5:
```
    |
821 |     patches = config.st.patches or [];
    |     ^
```
