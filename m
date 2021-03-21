From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zen-kernels: 5.11.5 -> 5.11.8
Date: Sun, 21 Mar 2021 09:14:24 +0000
Message-ID: <117107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117107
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

  18 packages marked as broken and skipped:

- linuxPackages_lqx.ixgbevf
- linuxPackages_lqx.lttng-modules
- linuxPackages_lqx.ndiswrapper
- linuxPackages_lqx.nvidia_x11_legacy304
- linuxPackages_lqx.phc-intel
- linuxPackages_lqx.r8125
- linuxPackages_lqx.rtl8723bs
- linuxPackages_lqx.sch_cake
- linuxPackages_lqx.tbs
- linuxPackages_zen.ixgbevf
- linuxPackages_zen.lttng-modules
- linuxPackages_zen.ndiswrapper
- linuxPackages_zen.nvidia_x11_legacy304
- linuxPackages_zen.phc-intel
- linuxPackages_zen.r8125
- linuxPackages_zen.rtl8723bs
- linuxPackages_zen.sch_cake
- linuxPackages_zen.tbs

  50 packages failed to build:

- linuxPackages_lqx.akvcam
- linuxPackages_lqx.amdgpu-pro
- linuxPackages_lqx.anbox
- linuxPackages_lqx.ati_drivers_x11
- linuxPackages_lqx.chipsec
- linuxPackages_lqx.cryptodev
- linuxPackages_lqx.dpdk
- linuxPackages_lqx.ena
- linuxPackages_lqx.evdi
- linuxPackages_lqx.mbp2018-bridge-drv
- linuxPackages_lqx.mwprocapture
- linuxPackages_lqx.mxu11x0
- linuxPackages_lqx.nvidia_x11_beta
- linuxPackages_lqx.nvidia_x11_legacy340
- linuxPackages_lqx.nvidia_x11_legacy390
- linuxPackages_lqx.nvidia_x11_vulkan_beta
- linuxPackages_lqx.openafs_1_9
- linuxPackages_lqx.rtl8192eu
- linuxPackages_lqx.rtl8812au
- linuxPackages_lqx.rtl8814au
- linuxPackages_lqx.rtl8821au
- linuxPackages_lqx.rtl88x2bu
- linuxPackages_lqx.rtl88xxau-aircrack
- linuxPackages_lqx.rtlwifi_new
- linuxPackages_lqx.virtualboxGuestAdditions
- linuxPackages_zen.akvcam
- linuxPackages_zen.amdgpu-pro
- linuxPackages_zen.anbox
- linuxPackages_zen.ati_drivers_x11
- linuxPackages_zen.chipsec
- linuxPackages_zen.cryptodev
- linuxPackages_zen.dpdk
- linuxPackages_zen.ena
- linuxPackages_zen.evdi
- linuxPackages_zen.mbp2018-bridge-drv
- linuxPackages_zen.mwprocapture
- linuxPackages_zen.mxu11x0
- linuxPackages_zen.nvidia_x11_beta
- linuxPackages_zen.nvidia_x11_legacy340
- linuxPackages_zen.nvidia_x11_legacy390
- linuxPackages_zen.nvidia_x11_vulkan_beta
- linuxPackages_zen.openafs_1_9
- linuxPackages_zen.rtl8192eu
- linuxPackages_zen.rtl8812au
- linuxPackages_zen.rtl8814au
- linuxPackages_zen.rtl8821au
- linuxPackages_zen.rtl88x2bu
- linuxPackages_zen.rtl88xxau-aircrack
- linuxPackages_zen.rtlwifi_new
- linuxPackages_zen.virtualboxGuestAdditions

  98 packages built:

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
- linuxPackages_lqx.nvidiabl
- linuxPackages_lqx.oci-seccomp-bpf-hook
- linuxPackages_lqx.openafs
- linuxPackages_lqx.openrazer
- linuxPackages_lqx.perf
- linuxPackages_lqx.ply
- linuxPackages_lqx.r8168
- linuxPackages_lqx.rtl8821ce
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
- linuxPackages_lqx.virtualbox
- linuxPackages_lqx.x86_energy_perf_policy
- linuxPackages_lqx.xpadneo
- linuxPackages_lqx.zenpower
- linuxPackages_lqx.zfs (linuxPackages_lqx.zfsUnstable)
- linuxPackages_zen.acpi_call
- linuxPackages_zen.asus-wmi-sensors
- linuxPackages_zen.batman_adv
- linuxPackages_zen.bbswitch
- linuxPackages_zen.bcc
- linuxPackages_zen.bpftrace
- linuxPackages_zen.broadcom_sta
- linuxPackages_zen.can-isotp
- linuxPackages_zen.cpupower
- linuxPackages_zen.ddcci-driver
- linuxPackages_zen.digimend
- linuxPackages_zen.facetimehd
- linuxPackages_zen.fwts-efi-runtime
- linuxPackages_zen.gcadapter-oc-kmod
- linuxPackages_zen.hyperv-daemons
- linuxPackages_zen.intel-speed-select
- linuxPackages_zen.it87
- linuxPackages_zen.jool
- linuxPackages_zen.kernel
- linuxPackages_zen.mba6x_bl
- linuxPackages_zen.netatop
- linuxPackages_zen.nvidia_x11
- linuxPackages_zen.nvidiabl
- linuxPackages_zen.oci-seccomp-bpf-hook
- linuxPackages_zen.openafs
- linuxPackages_zen.openrazer
- linuxPackages_zen.perf
- linuxPackages_zen.ply
- linuxPackages_zen.r8168
- linuxPackages_zen.rtl8821ce
- linuxPackages_zen.rtl8821cu
- linuxPackages_zen.sysdig
- linuxPackages_zen.system76
- linuxPackages_zen.system76-acpi
- linuxPackages_zen.system76-io
- linuxPackages_zen.systemtap
- linuxPackages_zen.tmon
- linuxPackages_zen.tp_smapi
- linuxPackages_zen.turbostat
- linuxPackages_zen.tuxedo-keyboard
- linuxPackages_zen.usbip
- linuxPackages_zen.v4l2loopback
- linuxPackages_zen.v86d
- linuxPackages_zen.vhba
- linuxPackages_zen.virtualbox
- linuxPackages_zen.x86_energy_perf_policy
- linuxPackages_zen.xpadneo
- linuxPackages_zen.zenpower
- linuxPackages_zen.zfs (linuxPackages_zen.zfsUnstable)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/117107
base-commit: c430ccbb77a263866d2b68e65a74ead595f55a76
