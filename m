From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxKernel.kernels.linux_5_19: drop
Date: Wed, 02 Nov 2022 12:47:36 +0000
Message-ID: <198992.c1300335266@nixpkgs.nixlore.dev>
In-Reply-To: <198992@nixpkgs.nixlore.dev>
References: <198992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198992#issuecomment-1300335266
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 198992` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  25 packages marked as broken and skipped:

- linuxKernel.packages.linux_testing_bcachefs.akvcam
- linuxKernel.packages.linux_testing_bcachefs.ax99100
- linuxKernel.packages.linux_testing_bcachefs.can-isotp
- linuxKernel.packages.linux_testing_bcachefs.ena
- linuxKernel.packages.linux_testing_bcachefs.intel-speed-select
- linuxKernel.packages.linux_testing_bcachefs.ixgbevf
- linuxKernel.packages.linux_testing_bcachefs.kvdo
- linuxKernel.packages.linux_testing_bcachefs.mwprocapture
- linuxKernel.packages.linux_testing_bcachefs.mxu11x0
- linuxKernel.packages.linux_testing_bcachefs.ndiswrapper
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_legacy340
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_legacy390
- linuxKernel.packages.linux_testing_bcachefs.nvidiabl
- linuxKernel.packages.linux_testing_bcachefs.openafs
- linuxKernel.packages.linux_testing_bcachefs.phc-intel
- linuxKernel.packages.linux_testing_bcachefs.r8125
- linuxKernel.packages.linux_testing_bcachefs.r8168
- linuxKernel.packages.linux_testing_bcachefs.rtl8188eus-aircrack
- linuxKernel.packages.linux_testing_bcachefs.rtl8192eu
- linuxKernel.packages.linux_testing_bcachefs.rtl8723bs
- linuxKernel.packages.linux_testing_bcachefs.rtl88xxau-aircrack
- linuxKernel.packages.linux_testing_bcachefs.sch_cake
- linuxKernel.packages.linux_testing_bcachefs.tbs
- linuxKernel.packages.linux_testing_bcachefs.vmware
- linuxKernel.packages.linux_testing_bcachefs.zfs

  10 packages failed to build:

- linuxKernel.packages.linux_testing_bcachefs.apfs
- linuxKernel.packages.linux_testing_bcachefs.evdi
- linuxKernel.packages.linux_testing_bcachefs.lttng-modules
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_legacy470
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_testing_bcachefs.prl-tools
- linuxKernel.packages.linux_testing_bcachefs.rtl8814au
- linuxKernel.packages.linux_testing_bcachefs.rtl8821ce
- linuxKernel.packages.linux_testing_bcachefs.rtlwifi_new

  70 packages built:

- linuxKernel.kernels.linux_testing_bcachefs
- linuxKernel.packages.linux_testing_bcachefs.acpi_call
- linuxKernel.packages.linux_testing_bcachefs.asus-ec-sensors
- linuxKernel.packages.linux_testing_bcachefs.asus-wmi-sensors
- linuxKernel.packages.linux_testing_bcachefs.batman_adv
- linuxKernel.packages.linux_testing_bcachefs.bbswitch
- linuxKernel.packages.linux_testing_bcachefs.broadcom_sta
- linuxKernel.packages.linux_testing_bcachefs.chipsec
- linuxKernel.packages.linux_testing_bcachefs.cpupower
- linuxKernel.packages.linux_testing_bcachefs.cryptodev
- linuxKernel.packages.linux_testing_bcachefs.ddcci-driver
- linuxKernel.packages.linux_testing_bcachefs.dddvb
- linuxKernel.packages.linux_testing_bcachefs.digimend
- linuxKernel.packages.linux_testing_bcachefs.dpdk
- linuxKernel.packages.linux_testing_bcachefs.dpdk-kmods
- linuxKernel.packages.linux_testing_bcachefs.facetimehd
- linuxKernel.packages.linux_testing_bcachefs.fwts-efi-runtime
- linuxKernel.packages.linux_testing_bcachefs.gcadapter-oc-kmod
- linuxKernel.packages.linux_testing_bcachefs.hid-ite8291r3
- linuxKernel.packages.linux_testing_bcachefs.hid-nintendo
- linuxKernel.packages.linux_testing_bcachefs.hyperv-daemons
- linuxKernel.packages.linux_testing_bcachefs.isgx
- linuxKernel.packages.linux_testing_bcachefs.it87
- linuxKernel.packages.linux_testing_bcachefs.ithc
- linuxKernel.packages.linux_testing_bcachefs.jool
- linuxKernel.packages.linux_testing_bcachefs.kvmfr
- linuxKernel.packages.linux_testing_bcachefs.liquidtux
- linuxKernel.packages.linux_testing_bcachefs.mba6x_bl
- linuxKernel.packages.linux_testing_bcachefs.mbp2018-bridge-drv
- linuxKernel.packages.linux_testing_bcachefs.netatop
- linuxKernel.packages.linux_testing_bcachefs.new-lg4ff
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_beta_open
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_production
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_production_open
- linuxKernel.packages.linux_testing_bcachefs.openrazer
- linuxKernel.packages.linux_testing_bcachefs.perf
- linuxKernel.packages.linux_testing_bcachefs.ply
- linuxKernel.packages.linux_testing_bcachefs.qc71_laptop
- linuxKernel.packages.linux_testing_bcachefs.rr-zen_workaround
- linuxKernel.packages.linux_testing_bcachefs.rtl8189es
- linuxKernel.packages.linux_testing_bcachefs.rtl8189fs
- linuxKernel.packages.linux_testing_bcachefs.rtl8812au
- linuxKernel.packages.linux_testing_bcachefs.rtl8821au
- linuxKernel.packages.linux_testing_bcachefs.rtl8821cu
- linuxKernel.packages.linux_testing_bcachefs.rtl88x2bu
- linuxKernel.packages.linux_testing_bcachefs.sysdig
- linuxKernel.packages.linux_testing_bcachefs.system76
- linuxKernel.packages.linux_testing_bcachefs.system76-acpi
- linuxKernel.packages.linux_testing_bcachefs.system76-io
- linuxKernel.packages.linux_testing_bcachefs.systemtap
- linuxKernel.packages.linux_testing_bcachefs.tmon
- linuxKernel.packages.linux_testing_bcachefs.tp_smapi
- linuxKernel.packages.linux_testing_bcachefs.turbostat
- linuxKernel.packages.linux_testing_bcachefs.tuxedo-keyboard
- linuxKernel.packages.linux_testing_bcachefs.usbip
- linuxKernel.packages.linux_testing_bcachefs.v4l2loopback
- linuxKernel.packages.linux_testing_bcachefs.v86d
- linuxKernel.packages.linux_testing_bcachefs.veikk-linux-driver
- linuxKernel.packages.linux_testing_bcachefs.vendor-reset
- linuxKernel.packages.linux_testing_bcachefs.vhba
- linuxKernel.packages.linux_testing_bcachefs.virtio_vmmci
- linuxKernel.packages.linux_testing_bcachefs.virtualbox
- linuxKernel.packages.linux_testing_bcachefs.virtualboxGuestAdditions
- linuxKernel.packages.linux_testing_bcachefs.vmm_clock
- linuxKernel.packages.linux_testing_bcachefs.x86_energy_perf_policy
- linuxKernel.packages.linux_testing_bcachefs.xone
- linuxKernel.packages.linux_testing_bcachefs.xpadneo
- linuxKernel.packages.linux_testing_bcachefs.zenpower
- linuxKernel.packages.linux_testing_bcachefs.zfsUnstable
