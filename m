From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux_5_8: 5.8.6 -> 5.8.7
Date: Sun, 06 Sep 2020 13:43:31 +0000
Message-ID: <97288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97288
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
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Result of `nixpkgs-review` [1](https://github.com/Mic92/nixpkgs-review)

  105 packages failed to build:
- linuxPackages_5_8.amdgpu-pro

- linuxPackages_5_8.anbox

- linuxPackages_5_8.ati_drivers_x11

- linuxPackages_5_8.batman_adv

- linuxPackages_5_8.can-isotp

- linuxPackages_5_8.chipsec

- linuxPackages_5_8.cryptodev

- linuxPackages_5_8.ena

- linuxPackages_5_8.exfat-nofuse

- linuxPackages_5_8.ixgbevf

- linuxPackages_5_8.lttng-modules

- linuxPackages_5_8.mwprocapture

- linuxPackages_5_8.mxu11x0

- linuxPackages_5_8.ndiswrapper

- linuxPackages_5_8.netatop

- linuxPackages_5_8.nvidia_x11_legacy304

- linuxPackages_5_8.nvidia_x11_legacy340

- linuxPackages_5_8.nvidia_x11_legacy390

- linuxPackages_5_8.nvidiabl

- linuxPackages_5_8.openafs

- linuxPackages_5_8.openafs_1_8

- linuxPackages_5_8.phc-intel

- linuxPackages_5_8.r8168

- linuxPackages_5_8.rtl8723bs

- linuxPackages_5_8.rtl8812au

- linuxPackages_5_8.rtl8814au

- linuxPackages_5_8.rtl8821au

- linuxPackages_5_8.rtl8821cu

- linuxPackages_5_8.rtl88x2bu

- linuxPackages_5_8.rtl88xxau-aircrack

- linuxPackages_5_8.rtlwifi_new

- linuxPackages_5_8.sch_cake

- linuxPackages_5_8.tbs

- linuxPackages_5_8.virtualbox

- linuxPackages_5_8.virtualboxGuestAdditions

- linuxPackages_latest-libre.amdgpu-pro

- linuxPackages_latest-libre.anbox

- linuxPackages_latest-libre.ati_drivers_x11

- linuxPackages_latest-libre.batman_adv

- linuxPackages_latest-libre.can-isotp

- linuxPackages_latest-libre.chipsec

- linuxPackages_latest-libre.cryptodev

- linuxPackages_latest-libre.ena

- linuxPackages_latest-libre.exfat-nofuse

- linuxPackages_latest-libre.ixgbevf

- linuxPackages_latest-libre.lttng-modules

- linuxPackages_latest-libre.mwprocapture

- linuxPackages_latest-libre.mxu11x0

- linuxPackages_latest-libre.ndiswrapper

- linuxPackages_latest-libre.netatop

- linuxPackages_latest-libre.nvidia_x11_legacy304

- linuxPackages_latest-libre.nvidia_x11_legacy340

- linuxPackages_latest-libre.nvidia_x11_legacy390

- linuxPackages_latest-libre.nvidiabl

- linuxPackages_latest-libre.openafs

- linuxPackages_latest-libre.openafs_1_8

- linuxPackages_latest-libre.phc-intel

- linuxPackages_latest-libre.r8168

- linuxPackages_latest-libre.rtl8723bs

- linuxPackages_latest-libre.rtl8812au

- linuxPackages_latest-libre.rtl8814au

- linuxPackages_latest-libre.rtl8821au

- linuxPackages_latest-libre.rtl8821cu

- linuxPackages_latest-libre.rtl88x2bu

- linuxPackages_latest-libre.rtl88xxau-aircrack

- linuxPackages_latest-libre.rtlwifi_new

- linuxPackages_latest-libre.sch_cake

- linuxPackages_latest-libre.tbs

- linuxPackages_latest-libre.virtualbox

- linuxPackages_latest-libre.virtualboxGuestAdditions

- linuxPackages_latest_xen_dom0.amdgpu-pro

- linuxPackages_latest_xen_dom0.anbox

- linuxPackages_latest_xen_dom0.ati_drivers_x11

- linuxPackages_latest_xen_dom0.batman_adv

- linuxPackages_latest_xen_dom0.can-isotp

- linuxPackages_latest_xen_dom0.chipsec

- linuxPackages_latest_xen_dom0.cryptodev

- linuxPackages_latest_xen_dom0.ena

- linuxPackages_latest_xen_dom0.exfat-nofuse

- linuxPackages_latest_xen_dom0.ixgbevf

- linuxPackages_latest_xen_dom0.lttng-modules

- linuxPackages_latest_xen_dom0.mwprocapture

- linuxPackages_latest_xen_dom0.mxu11x0

- linuxPackages_latest_xen_dom0.ndiswrapper

- linuxPackages_latest_xen_dom0.netatop

- linuxPackages_latest_xen_dom0.nvidia_x11_legacy304

- linuxPackages_latest_xen_dom0.nvidia_x11_legacy340

- linuxPackages_latest_xen_dom0.nvidia_x11_legacy390

- linuxPackages_latest_xen_dom0.nvidiabl

- linuxPackages_latest_xen_dom0.openafs

- linuxPackages_latest_xen_dom0.openafs_1_8

- linuxPackages_latest_xen_dom0.phc-intel

- linuxPackages_latest_xen_dom0.r8168

- linuxPackages_latest_xen_dom0.rtl8723bs

- linuxPackages_latest_xen_dom0.rtl8812au

- linuxPackages_latest_xen_dom0.rtl8814au

- linuxPackages_latest_xen_dom0.rtl8821au

- linuxPackages_latest_xen_dom0.rtl8821cu

- linuxPackages_latest_xen_dom0.rtl88x2bu

- linuxPackages_latest_xen_dom0.rtl88xxau-aircrack

- linuxPackages_latest_xen_dom0.rtlwifi_new

- linuxPackages_latest_xen_dom0.sch_cake

- linuxPackages_latest_xen_dom0.tbs

- linuxPackages_latest_xen_dom0.virtualbox

- linuxPackages_latest_xen_dom0.virtualboxGuestAdditions

  118 packages built:
- bpftool

- linuxPackages_5_8.acpi_call

- linuxPackages_5_8.asus-wmi-sensors

- linuxPackages_5_8.bbswitch

- linuxPackages_5_8.bcc

- linuxPackages_5_8.bpftrace

- linuxPackages_5_8.broadcom_sta

- linuxPackages_5_8.cpupower (linuxPackages_latest_xen_dom0.cpupower)

- linuxPackages_5_8.ddcci-driver

- linuxPackages_5_8.digimend

- linuxPackages_5_8.dpdk

- linuxPackages_5_8.evdi

- linuxPackages_5_8.facetimehd

- linuxPackages_5_8.fwts-efi-runtime

- linuxPackages_5_8.hyperv-daemons (linuxPackages_latest_xen_dom0.hyperv-daemons)

- linuxPackages_5_8.intel-speed-select (linuxPackages_latest_xen_dom0.intel-speed-select)

- linuxPackages_5_8.it87

- linuxPackages_5_8.jool

- linuxPackages_5_8.kernel

- linuxPackages_5_8.mba6x_bl

- linuxPackages_5_8.nvidia_x11

- linuxPackages_5_8.oci-seccomp-bpf-hook

- linuxPackages_5_8.openrazer

- linuxPackages_5_8.perf (linuxPackages_latest_xen_dom0.perf)

- linuxPackages_5_8.ply (linuxPackages_latest_xen_dom0.ply)

- linuxPackages_5_8.r8125

- linuxPackages_5_8.rtl8192eu

- linuxPackages_5_8.rtl8821ce

- linuxPackages_5_8.sysdig

- linuxPackages_5_8.systemtap

- linuxPackages_5_8.tmon (linuxPackages_latest_xen_dom0.tmon)

- linuxPackages_5_8.tp_smapi

- linuxPackages_5_8.turbostat (linuxPackages_latest_xen_dom0.turbostat)

- linuxPackages_5_8.tuxedo-keyboard

- linuxPackages_5_8.usbip (linuxPackages_latest_xen_dom0.usbip)

- linuxPackages_5_8.v4l2loopback

- linuxPackages_5_8.v86d

- linuxPackages_5_8.vhba

- linuxPackages_5_8.x86_energy_perf_policy (linuxPackages_latest_xen_dom0.x86_energy_perf_policy)

- linuxPackages_5_8.xpadneo

- linuxPackages_5_8.zenpower

- linuxPackages_5_8.zfs

- linuxPackages_5_8.zfsUnstable

- linuxPackages_latest-libre.acpi_call

- linuxPackages_latest-libre.asus-wmi-sensors

- linuxPackages_latest-libre.bbswitch

- linuxPackages_latest-libre.bcc

- linuxPackages_latest-libre.bpftrace

- linuxPackages_latest-libre.broadcom_sta

- linuxPackages_latest-libre.cpupower

- linuxPackages_latest-libre.ddcci-driver

- linuxPackages_latest-libre.digimend

- linuxPackages_latest-libre.dpdk

- linuxPackages_latest-libre.evdi

- linuxPackages_latest-libre.facetimehd

- linuxPackages_latest-libre.fwts-efi-runtime

- linuxPackages_latest-libre.hyperv-daemons

- linuxPackages_latest-libre.intel-speed-select

- linuxPackages_latest-libre.it87

- linuxPackages_latest-libre.jool

- linuxPackages_latest-libre.kernel

- linuxPackages_latest-libre.mba6x_bl

- linuxPackages_latest-libre.nvidia_x11

- linuxPackages_latest-libre.oci-seccomp-bpf-hook

- linuxPackages_latest-libre.openrazer

- linuxPackages_latest-libre.perf

- linuxPackages_latest-libre.ply

- linuxPackages_latest-libre.r8125

- linuxPackages_latest-libre.rtl8192eu

- linuxPackages_latest-libre.rtl8821ce

- linuxPackages_latest-libre.sysdig

- linuxPackages_latest-libre.systemtap

- linuxPackages_latest-libre.tmon

- linuxPackages_latest-libre.tp_smapi

- linuxPackages_latest-libre.turbostat

- linuxPackages_latest-libre.tuxedo-keyboard

- linuxPackages_latest-libre.usbip

- linuxPackages_latest-libre.v4l2loopback

- linuxPackages_latest-libre.v86d

- linuxPackages_latest-libre.vhba

- linuxPackages_latest-libre.x86_energy_perf_policy

- linuxPackages_latest-libre.xpadneo

- linuxPackages_latest-libre.zenpower

- linuxPackages_latest-libre.zfs

- linuxPackages_latest-libre.zfsUnstable

- linuxPackages_latest_xen_dom0.acpi_call

- linuxPackages_latest_xen_dom0.asus-wmi-sensors

- linuxPackages_latest_xen_dom0.bbswitch

- linuxPackages_latest_xen_dom0.bcc

- linuxPackages_latest_xen_dom0.bpftrace

- linuxPackages_latest_xen_dom0.broadcom_sta

- linuxPackages_latest_xen_dom0.ddcci-driver

- linuxPackages_latest_xen_dom0.digimend

- linuxPackages_latest_xen_dom0.dpdk

- linuxPackages_latest_xen_dom0.evdi

- linuxPackages_latest_xen_dom0.facetimehd

- linuxPackages_latest_xen_dom0.fwts-efi-runtime

- linuxPackages_latest_xen_dom0.it87

- linuxPackages_latest_xen_dom0.jool

- linuxPackages_latest_xen_dom0.kernel

- linuxPackages_latest_xen_dom0.mba6x_bl

- linuxPackages_latest_xen_dom0.nvidia_x11

- linuxPackages_latest_xen_dom0.oci-seccomp-bpf-hook

- linuxPackages_latest_xen_dom0.openrazer

- linuxPackages_latest_xen_dom0.r8125

- linuxPackages_latest_xen_dom0.rtl8192eu

- linuxPackages_latest_xen_dom0.rtl8821ce

- linuxPackages_latest_xen_dom0.sysdig

- linuxPackages_latest_xen_dom0.systemtap

- linuxPackages_latest_xen_dom0.tp_smapi

- linuxPackages_latest_xen_dom0.tuxedo-keyboard

- linuxPackages_latest_xen_dom0.v4l2loopback

- linuxPackages_latest_xen_dom0.v86d

- linuxPackages_latest_xen_dom0.vhba

- linuxPackages_latest_xen_dom0.xpadneo

- linuxPackages_latest_xen_dom0.zenpower

- linuxPackages_latest_xen_dom0.zfs

- linuxPackages_latest_xen_dom0.zfsUnstable

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97288
base-commit: 6e22c6ea6a80f51987477a5469b9f3fa230b0552
