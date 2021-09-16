From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod: 5.14.3 -> 5.14.4
Date: Thu, 16 Sep 2021 02:09:27 +0000
Message-ID: <138067.c920518903@nixpkgs.nixlore.dev>
In-Reply-To: <138067@nixpkgs.nixlore.dev>
References: <138067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138067#issuecomment-920518903
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138067` at fcbc01cd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  48 packages failed to build:

- linuxPackages_xanmod.kernel <https://gist.github.com/4f8c1c8a910f7bd40d64d7534e40297f> (linuxKernel.kernels.linux_xanmod)
- linuxPackages_xanmod.acpi_call <https://gist.github.com/acf2fa43a345e5f73eccfadc2009aeb9> (linuxKernel.packages.linux_xanmod.acpi_call)
- linuxPackages_xanmod.akvcam <https://gist.github.com/ff4ff462c9ba6ee2e599c7596daebd27> (linuxKernel.packages.linux_xanmod.akvcam)
- linuxPackages_xanmod.anbox <https://gist.github.com/37b1b5cb662b0f227eb7e578a31f4edf> (linuxKernel.packages.linux_xanmod.anbox)
- linuxPackages_xanmod.apfs <https://gist.github.com/12183e859f13a66260dfcd31e315d1a3> (linuxKernel.packages.linux_xanmod.apfs)
- linuxPackages_xanmod.batman_adv <https://gist.github.com/3d79f8f5fe55bd5bdec9d5b390378e4d> (linuxKernel.packages.linux_xanmod.batman_adv)
- linuxPackages_xanmod.bcc <https://gist.github.com/b1d366686fe70e2aa1ba728826c48793> (linuxKernel.packages.linux_xanmod.bcc)
- linuxPackages_xanmod.can-isotp <https://gist.github.com/fd9dc3ce3e9bb74ec20b0727e2b302e2> (linuxKernel.packages.linux_xanmod.can-isotp)
- linuxPackages_xanmod.cryptodev <https://gist.github.com/c20f10953abb6f522e6016d09a67adfc> (linuxKernel.packages.linux_xanmod.cryptodev)
- linuxPackages_xanmod.ddcci-driver <https://gist.github.com/7607a92f3819129fb7378d900888401e> (linuxKernel.packages.linux_xanmod.ddcci-driver)
- linuxPackages_xanmod.digimend <https://gist.github.com/0fa6ea9b9d7168eb72891ed669970665> (linuxKernel.packages.linux_xanmod.digimend)
- linuxPackages_xanmod.ena <https://gist.github.com/b9eb7a60a90d92c2c25678317a7101bc> (linuxKernel.packages.linux_xanmod.ena)
- linuxPackages_xanmod.evdi <https://gist.github.com/207a140534fbe2ed525ff300e45d043b> (linuxKernel.packages.linux_xanmod.evdi)
- linuxPackages_xanmod.fwts-efi-runtime <https://gist.github.com/9c4c6a8d399125a57e9786035b77f7cd> (linuxKernel.packages.linux_xanmod.fwts-efi-runtime)
- linuxPackages_xanmod.gcadapter-oc-kmod <https://gist.github.com/e88fb2274ef01eda455a91c3d112dfe1> (linuxKernel.packages.linux_xanmod.gcadapter-oc-kmod)
- linuxPackages_xanmod.hid-nintendo <https://gist.github.com/65d4417b4877392fef1c4004cd03da27> (linuxKernel.packages.linux_xanmod.hid-nintendo)
- linuxPackages_xanmod.jool <https://gist.github.com/412f595a476a8cd1b039b5cc39abdaa0> (linuxKernel.packages.linux_xanmod.jool)
- linuxPackages_xanmod.lttng-modules <https://gist.github.com/5d2d5ff4fc335ef76b8a1a765e794927> (linuxKernel.packages.linux_xanmod.lttng-modules)
- linuxPackages_xanmod.mba6x_bl <https://gist.github.com/427abb4723a9266997a8ce18e010b757> (linuxKernel.packages.linux_xanmod.mba6x_bl)
- linuxPackages_xanmod.mbp2018-bridge-drv <https://gist.github.com/0313a75b0a0a4be0b8a93a9d22e0d1c0> (linuxKernel.packages.linux_xanmod.mbp2018-bridge-drv)
- linuxPackages_xanmod.mwprocapture <https://gist.github.com/79017b4be6616b9b95d1d846518f3f0b> (linuxKernel.packages.linux_xanmod.mwprocapture)
- linuxPackages_xanmod.mxu11x0 <https://gist.github.com/630a064d315d50e76430bef4c6dd9364> (linuxKernel.packages.linux_xanmod.mxu11x0)
- linuxPackages_xanmod.netatop <https://gist.github.com/f3861e90bd46d72de32098e11f1f3fdd> (linuxKernel.packages.linux_xanmod.netatop)
- linuxPackages_xanmod.oci-seccomp-bpf-hook <https://gist.github.com/ad02134ba36d1e148c182327b8603ad3> (linuxKernel.packages.linux_xanmod.oci-seccomp-bpf-hook)
- linuxPackages_xanmod.openafs <https://gist.github.com/7520a0602d702757620f3f77f4a550e7> (linuxKernel.packages.linux_xanmod.openafs ,linuxPackages_xanmod.openafs_1_8)
- linuxPackages_xanmod.openafs_1_9 <https://gist.github.com/57e04b51ac87b16f07ec663734168fbd> (linuxKernel.packages.linux_xanmod.openafs_1_9)
- linuxPackages_xanmod.openrazer <https://gist.github.com/6b4e910327d364b61328afd1f10335a4> (linuxKernel.packages.linux_xanmod.openrazer)
- linuxPackages_xanmod.perf <https://gist.github.com/f50f17461e0fecbd5c83012ef2abc047> (linuxKernel.packages.linux_xanmod.perf)
- linuxPackages_xanmod.r8125 <https://gist.github.com/17583a1fc8ceb65088177f3655f0bf6f> (linuxKernel.packages.linux_xanmod.r8125)
- linuxPackages_xanmod.r8168 <https://gist.github.com/834bbdc33dc7ed595d026b39a40cb67e> (linuxKernel.packages.linux_xanmod.r8168)
- linuxPackages_xanmod.rtl8192eu <https://gist.github.com/7be4075efeedde55f2bcf4435def3c30> (linuxKernel.packages.linux_xanmod.rtl8192eu)
- linuxPackages_xanmod.rtl8723bs <https://gist.github.com/7e0f5d4ed9c7218dd710102c885c47cd> (linuxKernel.packages.linux_xanmod.rtl8723bs)
- linuxPackages_xanmod.rtl8812au <https://gist.github.com/c0d20abafa9f362c3d54109174cc9792> (linuxKernel.packages.linux_xanmod.rtl8812au)
- linuxPackages_xanmod.rtl8821ce <https://gist.github.com/e3e79e1ad358935286f46e775b642b18> (linuxKernel.packages.linux_xanmod.rtl8821ce)
- linuxPackages_xanmod.rtl8821cu <https://gist.github.com/7cab9b94cd31070e552813a84e43c59b> (linuxKernel.packages.linux_xanmod.rtl8821cu)
- linuxPackages_xanmod.rtl88x2bu <https://gist.github.com/e07059ef586d632167a47f63b995379b> (linuxKernel.packages.linux_xanmod.rtl88x2bu)
- linuxPackages_xanmod.rtw88 <https://gist.github.com/33a7532832700f471d5ceb42292c4980> (linuxPackages_xanmod.rtlwifi_new)
- linuxPackages_xanmod.rtw89 <https://gist.github.com/157507bad9c7881c4aadaf1530fc01ac> (linuxKernel.packages.linux_xanmod.rtw89)
- linuxPackages_xanmod.sch_cake <https://gist.github.com/53277c1603afd591a42bbeb8c9c7da3e> (linuxKernel.packages.linux_xanmod.sch_cake)
- linuxPackages_xanmod.systemtap <https://gist.github.com/b61a688de0c2c376016a931f32dbc644> (linuxKernel.packages.linux_xanmod.systemtap)
- linuxPackages_xanmod.tuxedo-keyboard <https://gist.github.com/f1460749ad23487e824ed76a4b9b496b> (linuxKernel.packages.linux_xanmod.tuxedo-keyboard)
- linuxPackages_xanmod.v4l2loopback <https://gist.github.com/f715a9cfb908674552271fdf79e7998b> (linuxKernel.packages.linux_xanmod.v4l2loopback)
- linuxPackages_xanmod.veikk-linux-driver <https://gist.github.com/cce3cb0d2f7d6eb89ca61cd05ca3af9c> (linuxKernel.packages.linux_xanmod.veikk-linux-driver)
- linuxPackages_xanmod.vhba <https://gist.github.com/7b28607ea9fbe761cbfe199caea90c66> (linuxKernel.packages.linux_xanmod.vhba)
- linuxPackages_xanmod.xmm7360-pci <https://gist.github.com/665874eb05dd0602a6e89f4e164dbd9b> (linuxKernel.packages.linux_xanmod.xmm7360-pci)
- linuxPackages_xanmod.xpadneo <https://gist.github.com/d8bd1c530fd6aa904fdc7ef50d6f65b0> (linuxKernel.packages.linux_xanmod.xpadneo)
- linuxPackages_xanmod.zfs <https://gist.github.com/d47e8942c14ae90228c03fe804128f83> (linuxKernel.packages.linux_xanmod.zfs ,linuxPackages_xanmod.zfsStable)
- linuxPackages_xanmod.zfsUnstable <https://gist.github.com/0ee290452d16bb10e759c281e52baec4> (linuxKernel.packages.linux_xanmod.zfsUnstable)

  1 package skipped due to time constraints:

- linuxPackages_xanmod.dpdk-kmods (linuxKernel.packages.linux_xanmod.dpdk-kmods)

  4 packages built successfully:

- linuxPackages_xanmod.cpupower (linuxKernel.packages.linux_xanmod.cpupower)
- linuxPackages_xanmod.hyperv-daemons (linuxKernel.packages.linux_xanmod.hyperv-daemons)
- linuxPackages_xanmod.tmon (linuxKernel.packages.linux_xanmod.tmon)
- linuxPackages_xanmod.usbip (linuxKernel.packages.linux_xanmod.usbip)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
