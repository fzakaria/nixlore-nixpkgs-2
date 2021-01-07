From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux_zen: 5.10.1 -> 5.10.5
Date: Thu, 07 Jan 2021 16:24:17 +0000
Message-ID: <108688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108688
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Closes https://github.com/NixOS/nixpkgs/pull/108239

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

/marvin opt-in
/status needs_reviewer

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- linuxPackages_zen.ixgbevf
- linuxPackages_zen.lttng-modules
- linuxPackages_zen.ndiswrapper
- linuxPackages_zen.nvidia_x11_legacy304
- linuxPackages_zen.phc-intel
- linuxPackages_zen.rtl8723bs
- linuxPackages_zen.sch_cake
- linuxPackages_zen.tbs

  23 packages failed to build:

- linuxPackages_zen.akvcam
- linuxPackages_zen.amdgpu-pro
- linuxPackages_zen.anbox
- linuxPackages_zen.ati_drivers_x11
- linuxPackages_zen.chipsec
- linuxPackages_zen.cryptodev
- linuxPackages_zen.dpdk
- linuxPackages_zen.ena
- linuxPackages_zen.mwprocapture
- linuxPackages_zen.mxu11x0
- linuxPackages_zen.nvidia_x11_legacy340
- linuxPackages_zen.nvidia_x11_legacy390
- linuxPackages_zen.oci-seccomp-bpf-hook
- linuxPackages_zen.rtl8192eu
- linuxPackages_zen.rtl8812au
- linuxPackages_zen.rtl8814au
- linuxPackages_zen.rtl8821au
- linuxPackages_zen.rtl8821ce
- linuxPackages_zen.rtl88x2bu
- linuxPackages_zen.rtl88xxau-aircrack
- linuxPackages_zen.rtlwifi_new
- linuxPackages_zen.virtualbox
- linuxPackages_zen.virtualboxGuestAdditions

  51 packages built:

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
- linuxPackages_zen.evdi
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
- linuxPackages_zen.nvidia_x11_beta
- linuxPackages_zen.nvidia_x11_vulkan_beta
- linuxPackages_zen.nvidiabl
- linuxPackages_zen.openafs
- linuxPackages_zen.openafs_1_9
- linuxPackages_zen.openrazer
- linuxPackages_zen.perf
- linuxPackages_zen.ply
- linuxPackages_zen.r8125
- linuxPackages_zen.r8168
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
- linuxPackages_zen.x86_energy_perf_policy
- linuxPackages_zen.xpadneo
- linuxPackages_zen.zenpower
- linuxPackages_zen.zfs (linuxPackages_zen.zfsUnstable)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/108688
base-commit: 50e382b43d429bb871115f534313cbce21cd0a47
