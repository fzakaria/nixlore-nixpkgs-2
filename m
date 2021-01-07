From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux_lqx: 5.9.16 -> 5.10.5
Date: Thu, 07 Jan 2021 09:56:53 +0000
Message-ID: <108647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108647
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- linuxPackages_lqx.ixgbevf
- linuxPackages_lqx.lttng-modules
- linuxPackages_lqx.ndiswrapper
- linuxPackages_lqx.nvidia_x11_legacy304
- linuxPackages_lqx.phc-intel
- linuxPackages_lqx.rtl8723bs
- linuxPackages_lqx.sch_cake
- linuxPackages_lqx.tbs

  23 packages failed to build:

- linuxPackages_lqx.akvcam
- linuxPackages_lqx.amdgpu-pro
- linuxPackages_lqx.anbox
- linuxPackages_lqx.ati_drivers_x11
- linuxPackages_lqx.chipsec
- linuxPackages_lqx.cryptodev
- linuxPackages_lqx.dpdk
- linuxPackages_lqx.ena
- linuxPackages_lqx.mwprocapture
- linuxPackages_lqx.mxu11x0
- linuxPackages_lqx.nvidia_x11_legacy340
- linuxPackages_lqx.nvidia_x11_legacy390
- linuxPackages_lqx.oci-seccomp-bpf-hook
- linuxPackages_lqx.rtl8192eu
- linuxPackages_lqx.rtl8812au
- linuxPackages_lqx.rtl8814au
- linuxPackages_lqx.rtl8821au
- linuxPackages_lqx.rtl8821ce
- linuxPackages_lqx.rtl88x2bu
- linuxPackages_lqx.rtl88xxau-aircrack
- linuxPackages_lqx.rtlwifi_new
- linuxPackages_lqx.virtualbox
- linuxPackages_lqx.virtualboxGuestAdditions

  51 packages built:

- linuxPackages_lqx.acpi_call
- linuxPackages_lqx.asus-wmi-sensors
- linuxPackages_lqx.batman_adv
- linuxPackages_lqx.bbswitch
- linuxPackages_lqx.bcc
- linuxPackages_lqx.bpftrace
- linuxPackages_lqx.broadcom_sta
- linuxPackages_lqx.can-isotp
- linuxPackages_lqx.cpupower
- linuxPackages_lqx.ddcci-driver
- linuxPackages_lqx.digimend
- linuxPackages_lqx.evdi
- linuxPackages_lqx.facetimehd
- linuxPackages_lqx.fwts-efi-runtime
- linuxPackages_lqx.gcadapter-oc-kmod
- linuxPackages_lqx.hyperv-daemons
- linuxPackages_lqx.intel-speed-select
- linuxPackages_lqx.it87
- linuxPackages_lqx.jool
- linuxPackages_lqx.kernel
- linuxPackages_lqx.mba6x_bl
- linuxPackages_lqx.netatop
- linuxPackages_lqx.nvidia_x11
- linuxPackages_lqx.nvidia_x11_beta
- linuxPackages_lqx.nvidia_x11_vulkan_beta
- linuxPackages_lqx.nvidiabl
- linuxPackages_lqx.openafs
- linuxPackages_lqx.openafs_1_9
- linuxPackages_lqx.openrazer
- linuxPackages_lqx.perf
- linuxPackages_lqx.ply
- linuxPackages_lqx.r8125
- linuxPackages_lqx.r8168
- linuxPackages_lqx.rtl8821cu
- linuxPackages_lqx.sysdig
- linuxPackages_lqx.system76
- linuxPackages_lqx.system76-acpi
- linuxPackages_lqx.system76-io
- linuxPackages_lqx.systemtap
- linuxPackages_lqx.tmon
- linuxPackages_lqx.tp_smapi
- linuxPackages_lqx.turbostat
- linuxPackages_lqx.tuxedo-keyboard
- linuxPackages_lqx.usbip
- linuxPackages_lqx.v4l2loopback
- linuxPackages_lqx.v86d
- linuxPackages_lqx.vhba
- linuxPackages_lqx.x86_energy_perf_policy
- linuxPackages_lqx.xpadneo
- linuxPackages_lqx.zenpower
- linuxPackages_lqx.zfs (linuxPackages_lqx.zfsUnstable)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/108647
base-commit: 31eeb468edc92bf78f42ec3c1dcbe934daf76f54
