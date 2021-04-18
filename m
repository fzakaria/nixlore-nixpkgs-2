From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: Remove CONFIG_BLK_DEV_RAM=y (remove /dev/ram* devices)
Date: Sun, 18 Apr 2021 07:03:52 +0000
Message-ID: <119770.c821945415@nixpkgs.nixlore.dev>
In-Reply-To: <119770@nixpkgs.nixlore.dev>
References: <119770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119770#issuecomment-821945415
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119770` at 610d831a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  501 packages marked as broken and skipped:

- linux-libre
- linuxPackages-libre.acpi_call
- linuxPackages-libre.akvcam
- linuxPackages-libre.amdgpu-pro
- linuxPackages-libre.anbox
- linuxPackages-libre.asus-wmi-sensors
- linuxPackages-libre.batman_adv
- linuxPackages-libre.bbswitch
- linuxPackages-libre.bcc
- linuxPackages-libre.bpftrace
- ...

  14 packages failed to build:

- crosvm <https://gist.github.com/6356c64b2b8499bf3334ccd6eca01d72>
- linuxPackages.amdgpu-pro <https://gist.github.com/dac34cb234aa5f5ad3f367e025a568d8> (linuxPackages_5_10.amdgpu-pro)
- linuxPackages.anbox <https://gist.github.com/5746692f56037973528ec8c039665192> (linuxPackages_5_10.anbox)
- linuxPackages.cryptodev <https://gist.github.com/f7d160a06b9bc815a4c50336530a3633> (linuxPackages_5_10.cryptodev)
- linuxPackages.mbp2018-bridge-drv <https://gist.github.com/e685e8e318111e373a1e09fd97d444bb> (linuxPackages_5_10.mbp2018-bridge-drv)
- linuxPackages.mwprocapture <https://gist.github.com/4f1aa8e9c6f4fffc32a1e2ac579646a3> (linuxPackages_5_10.mwprocapture)
- linuxPackages.mxu11x0 <https://gist.github.com/94c6086f05fc51843ae4682ede991b5c> (linuxPackages_5_10.mxu11x0)
- linuxPackages.nvidia_x11_legacy340 <https://gist.github.com/3d539ef56d9d3f65ca21c6582770d8b2> (linuxPackages_5_10.nvidia_x11_legacy340)
- linuxPackages.nvidia_x11_legacy390 <https://gist.github.com/45a1f7a30431dc8fcc73c42919c83200> (linuxPackages_5_10.nvidia_x11_legacy390)
- linuxPackages.rtl8192eu <https://gist.github.com/ff51b5ef5afd0cbe606390fb16bd1ccd> (linuxPackages_5_10.rtl8192eu)
- linuxPackages.rtl8812au <https://gist.github.com/106a03b14666bac856e7ec88982b7f63> (linuxPackages_5_10.rtl8812au)
- linuxPackages.rtl8814au <https://gist.github.com/6a568f136177c3094a8259e625ba2a30> (linuxPackages_5_10.rtl8814au)
- linuxPackages.rtl8821au <https://gist.github.com/20f71ad2bd08173ac6e9a7a61c9f003d> (linuxPackages_5_10.rtl8821au)
- linuxPackages.rtl88xxau-aircrack <https://gist.github.com/867d8b2bc5787a2319d258900ac2e8e3> (linuxPackages_5_10.rtl88xxau-aircrack)

  1072 packages skipped due to time constraints:

- cryptodev (linuxPackages_4_9.cryptodev)
- displaylink
- linux-rt (linux-rt_5_4)
- linux-rt_5_10
- linux-rt_5_11 (linux-rt_latest)
- linuxPackages.dpdk (linuxPackages_5_10.dpdk)
- linuxPackages.openafs (linuxPackages.openafs_1_8 ,linuxPackages_5_10.openafs ,linuxPackages_5_10.openafs_1_8)
- linuxPackages.openafs_1_9 (linuxPackages_5_10.openafs_1_9)
- linuxPackages.virtualbox (linuxPackages_5_10.virtualbox)
- linuxPackages_4_14.acpi_call
- ...

  51 packages built successfully:

- bumblebee
- geekbench
- linux (linuxPackages.kernel ,linuxPackages_5_10.kernel ,linux_5_10)
- linuxPackages.acpi_call (linuxPackages_5_10.acpi_call)
- linuxPackages.akvcam (linuxPackages_5_10.akvcam)
- linuxPackages.asus-wmi-sensors (linuxPackages_5_10.asus-wmi-sensors)
- linuxPackages.batman_adv (linuxPackages_5_10.batman_adv)
- linuxPackages.bbswitch (linuxPackages_5_10.bbswitch)
- linuxPackages.bcc (linuxPackages_5_10.bcc)
- linuxPackages.bpftrace (linuxPackages_5_10.bpftrace)
- linuxPackages.broadcom_sta (linuxPackages_5_10.broadcom_sta)
- linuxPackages.can-isotp (linuxPackages_5_10.can-isotp)
- linuxPackages.chipsec (linuxPackages_5_10.chipsec)
- linuxPackages.ddcci-driver (linuxPackages_5_10.ddcci-driver)
- linuxPackages.digimend (linuxPackages_5_10.digimend)
- linuxPackages.ena (linuxPackages_5_10.ena)
- linuxPackages.evdi (linuxPackages_5_10.evdi)
- linuxPackages.facetimehd (linuxPackages_5_10.facetimehd)
- linuxPackages.fwts-efi-runtime (linuxPackages_5_10.fwts-efi-runtime)
- linuxPackages.gcadapter-oc-kmod (linuxPackages_5_10.gcadapter-oc-kmod)
- linuxPackages.isgx (linuxPackages_5_10.isgx)
- linuxPackages.it87 (linuxPackages_5_10.it87)
- linuxPackages.jool (linuxPackages_5_10.jool)
- linuxPackages.mba6x_bl (linuxPackages_5_10.mba6x_bl)
- linuxPackages.netatop (linuxPackages_5_10.netatop)
- linuxPackages.nvidia_x11 (linuxPackages_5_10.nvidia_x11)
- linuxPackages.nvidia_x11_beta (linuxPackages_5_10.nvidia_x11_beta)
- linuxPackages.nvidia_x11_vulkan_beta (linuxPackages_5_10.nvidia_x11_vulkan_beta)
- linuxPackages.nvidiabl (linuxPackages_5_10.nvidiabl)
- linuxPackages.oci-seccomp-bpf-hook (linuxPackages_5_10.oci-seccomp-bpf-hook)
- linuxPackages.openrazer (linuxPackages_5_10.openrazer)
- linuxPackages.r8168 (linuxPackages_5_10.r8168)
- linuxPackages.rtl8821ce (linuxPackages_5_10.rtl8821ce)
- linuxPackages.rtl8821cu (linuxPackages_5_10.rtl8821cu)
- linuxPackages.rtl88x2bu (linuxPackages_5_10.rtl88x2bu)
- linuxPackages.rtw88 (linuxPackages.rtlwifi_new ,linuxPackages_5_10.rtlwifi_new ,linuxPackages_5_10.rtw88)
- linuxPackages.sysdig (linuxPackages_5_10.sysdig)
- linuxPackages.system76 (linuxPackages_5_10.system76)
- linuxPackages.system76-acpi (linuxPackages_5_10.system76-acpi)
- linuxPackages.system76-io (linuxPackages_5_10.system76-io)
- linuxPackages.systemtap (linuxPackages_5_10.systemtap)
- linuxPackages.tp_smapi (linuxPackages_5_10.tp_smapi)
- linuxPackages.tuxedo-keyboard (linuxPackages_5_10.tuxedo-keyboard)
- linuxPackages.v4l2loopback (linuxPackages_5_10.v4l2loopback)
- linuxPackages.v86d (linuxPackages_5_10.v86d)
- linuxPackages.vendor-reset (linuxPackages_5_10.vendor-reset)
- linuxPackages.vhba (linuxPackages_5_10.vhba)
- linuxPackages.virtualboxGuestAdditions (linuxPackages_5_10.virtualboxGuestAdditions)
- linuxPackages.xpadneo (linuxPackages_5_10.xpadneo)
- linuxPackages.zenpower (linuxPackages_5_10.zenpower)
- linuxPackages.zfs (linuxPackages.zfsStable ,linuxPackages.zfsUnstable ,linuxPackages_5_10.zfs ,linuxPackages_5_10.zfsStable ,linuxPackages_5_10.zfsUnstable)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
