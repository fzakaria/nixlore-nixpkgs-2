From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-21.05] Kernels 2021-09-10
Date: Sun, 12 Sep 2021 01:01:31 +0000
Message-ID: <137434.c917516774@nixpkgs.nixlore.dev>
In-Reply-To: <137434@nixpkgs.nixlore.dev>
References: <137434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137434#issuecomment-917516774
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137434` at 075f6399 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  45 packages failed to build:

- linuxPackages_hardened.acpi_call <https://gist.github.com/e701fab5b653737cb01acb5ef5f3f0eb> (linuxPackages_latest_hardened.acpi_call)
- linuxPackages_hardened.akvcam <https://gist.github.com/1d97f7e0c353ea15d0932eaf8e419d50> (linuxPackages_latest_hardened.akvcam)
- linuxPackages_hardened.anbox <https://gist.github.com/39c76b9dd566200b315eff5ef9d418dd> (linuxPackages_latest_hardened.anbox)
- linuxPackages_hardened.batman_adv <https://gist.github.com/1649c97976d37000e1a69b9e3dc1fe3e> (linuxPackages_latest_hardened.batman_adv)
- linuxPackages_hardened.bcc <https://gist.github.com/2d467b9e761d73da41aedefda04ade19> (linuxPackages_latest_hardened.bcc)
- linuxPackages_hardened.can-isotp <https://gist.github.com/ba203b43da78c2c9f598a91f2fde072b> (linuxPackages_latest_hardened.can-isotp)
- linuxPackages_hardened.cryptodev <https://gist.github.com/068aecd7092b5817f5e896005057d936> (linuxPackages_latest_hardened.cryptodev)
- linuxPackages_hardened.ddcci-driver <https://gist.github.com/e5025e9e26d41ece010b7c47ff36eb13> (linuxPackages_latest_hardened.ddcci-driver)
- linuxPackages_hardened.digimend <https://gist.github.com/1393957e1cc26d137296516dc88c6ee8> (linuxPackages_latest_hardened.digimend)
- linuxPackages_hardened.dpdk-kmods <https://gist.github.com/cc815a23fa99bf87d842e6a832b5d5fa> (linuxPackages_latest_hardened.dpdk-kmods)
- linuxPackages_hardened.ena <https://gist.github.com/887b6bdc65fb1a1d9a90fee9d0b0a095> (linuxPackages_latest_hardened.ena)
- linuxPackages_hardened.evdi <https://gist.github.com/58aef05220c7885cbde56eb0457df5cb> (linuxPackages_latest_hardened.evdi)
- linuxPackages_hardened.fwts-efi-runtime <https://gist.github.com/0a23a53d97a08717024064ddafc01492> (linuxPackages_latest_hardened.fwts-efi-runtime)
- linuxPackages_hardened.gcadapter-oc-kmod <https://gist.github.com/249ec887479d2bf937d0fb2371606fd7> (linuxPackages_latest_hardened.gcadapter-oc-kmod)
- linuxPackages_hardened.hid-nintendo <https://gist.github.com/cb243de81209853a2b30fafba56bc322> (linuxPackages_latest_hardened.hid-nintendo)
- linuxPackages_hardened.jool <https://gist.github.com/d68190321092ac4a34a95ae797c7157e> (linuxPackages_latest_hardened.jool)
- linux_hardened <https://gist.github.com/a072d9bc282e2c25ac384aadc13ef160> (linuxPackages_hardened.kernel ,linux_latest_hardened)
- linuxPackages_hardened.lttng-modules <https://gist.github.com/d761821d46e23cc3f73634c67b5b5290> (linuxPackages_latest_hardened.lttng-modules)
- linuxPackages_hardened.mba6x_bl <https://gist.github.com/b49ab6f34f6567a8b464d30c6c181279> (linuxPackages_latest_hardened.mba6x_bl)
- linuxPackages_hardened.mbp2018-bridge-drv <https://gist.github.com/1abbbb3678bb572018bc1bb780398a79> (linuxPackages_latest_hardened.mbp2018-bridge-drv)
- linuxPackages_hardened.mwprocapture <https://gist.github.com/d394ac2e4b96ae6dc45793ff5d1ecb8b> (linuxPackages_latest_hardened.mwprocapture)
- linuxPackages_hardened.mxu11x0 <https://gist.github.com/108bc3fffefb64a8a899262da0129d5c> (linuxPackages_latest_hardened.mxu11x0)
- linuxPackages_hardened.netatop <https://gist.github.com/33dfaa95750d065165ebe93310fd87c0> (linuxPackages_latest_hardened.netatop)
- linuxPackages_hardened.oci-seccomp-bpf-hook <https://gist.github.com/d0206b2612550ed9ba15b87ec90a8128> (linuxPackages_latest_hardened.oci-seccomp-bpf-hook)
- linuxPackages_hardened.openafs <https://gist.github.com/46c6e2f7ca003d0d70531c15b13ca687> (linuxPackages_hardened.openafs_1_8 ,linuxPackages_latest_hardened.openafs ,linuxPackages_latest_hardened.openafs_1_8)
- linuxPackages_hardened.openafs_1_9 <https://gist.github.com/7393a67b46f5601dddad83e60e759160> (linuxPackages_latest_hardened.openafs_1_9)
- linuxPackages_hardened.openrazer <https://gist.github.com/0e4b29670246545957a387ce11760639> (linuxPackages_latest_hardened.openrazer)
- linuxPackages_hardened.r8125 <https://gist.github.com/4b3d2f6a54b5c3d61e7a51510c21bcf7> (linuxPackages_latest_hardened.r8125)
- linuxPackages_hardened.r8168 <https://gist.github.com/76ac6bd086c05958cc8d750cdac8690e> (linuxPackages_latest_hardened.r8168)
- linuxPackages_hardened.rtl8192eu <https://gist.github.com/fac3fc3347a8e874c08102cc7e63a014> (linuxPackages_latest_hardened.rtl8192eu)
- linuxPackages_hardened.rtl8723bs <https://gist.github.com/25cb7d138627e4b6b9d3e394542baf46> (linuxPackages_latest_hardened.rtl8723bs)
- linuxPackages_hardened.rtl8812au <https://gist.github.com/943a9b12903eca29b7c30b71d51ae607> (linuxPackages_latest_hardened.rtl8812au)
- linuxPackages_hardened.rtl8821ce <https://gist.github.com/f373195a19d3dcd2a92c9c638fe15b76> (linuxPackages_latest_hardened.rtl8821ce)
- linuxPackages_hardened.rtl8821cu <https://gist.github.com/408463b5aa2ba63211caa0f48a47bf59> (linuxPackages_latest_hardened.rtl8821cu)
- linuxPackages_hardened.rtl88x2bu <https://gist.github.com/7299ba394b62af1225eccbd2e55bd1e3> (linuxPackages_latest_hardened.rtl88x2bu)
- linuxPackages_hardened.rtw88 <https://gist.github.com/9ab206d5cc51ae850a59b01aca0da885> (linuxPackages_hardened.rtlwifi_new ,linuxPackages_latest_hardened.rtlwifi_new ,linuxPackages_latest_hardened.rtw88)
- linuxPackages_hardened.rtw89 <https://gist.github.com/5fa16c734a5b0e1e3658a8ee144768c8> (linuxPackages_latest_hardened.rtw89)
- linuxPackages_hardened.sch_cake <https://gist.github.com/c57209500d87070c17a71b0ce8152a3a> (linuxPackages_latest_hardened.sch_cake)
- linuxPackages_hardened.systemtap <https://gist.github.com/3212591d9566ca84c00bd89d2cb16bf7> (linuxPackages_latest_hardened.systemtap)
- linuxPackages_hardened.tuxedo-keyboard <https://gist.github.com/644c2a9beb7b0663a2f631ee78ffebae> (linuxPackages_latest_hardened.tuxedo-keyboard)
- linuxPackages_hardened.v4l2loopback <https://gist.github.com/3711cc8bf9cb1d8e06f4d37a1e40770c> (linuxPackages_latest_hardened.v4l2loopback)
- linuxPackages_hardened.vhba <https://gist.github.com/3d9b5a43913bc15d3226cd2a05632a95> (linuxPackages_latest_hardened.vhba)
- linuxPackages_hardened.xpadneo <https://gist.github.com/13f36e4a1048d9ab3fc8713feb601388> (linuxPackages_latest_hardened.xpadneo)
- linuxPackages_hardened.zfs <https://gist.github.com/c273ef6d4dc69588e2eff816d0d2123f> (linuxPackages_hardened.zfsStable ,linuxPackages_latest_hardened.zfs ,linuxPackages_latest_hardened.zfsStable)
- linuxPackages_hardened.zfsUnstable <https://gist.github.com/654fc32c9745104417c4d046319708c5> (linuxPackages_latest_hardened.zfsUnstable)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 137434` at 075f6399 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  76 packages failed to build:

- linuxPackages_hardened.acpi_call <https://gist.github.com/729ec5f7f26cd6daae79e6d4d0a55b5c> (linuxPackages_latest_hardened.acpi_call)
- linuxPackages_hardened.akvcam <https://gist.github.com/6d09cbd194bdedb940e489249dcef419> (linuxPackages_latest_hardened.akvcam)
- linuxPackages_hardened.amdgpu-pro <https://gist.github.com/03777abed6a6825c2f043ecab3a3c469> (linuxPackages_latest_hardened.amdgpu-pro)
- linuxPackages_hardened.anbox <https://gist.github.com/5c2acb55cd9d4ba8bd411f82e1f3c9ad> (linuxPackages_latest_hardened.anbox)
- linuxPackages_hardened.asus-wmi-sensors <https://gist.github.com/e24c6439971ef71cfd36b8b0761db97b> (linuxPackages_latest_hardened.asus-wmi-sensors)
- linuxPackages_hardened.batman_adv <https://gist.github.com/f82540569978311b77cce12fecdaef45> (linuxPackages_latest_hardened.batman_adv)
- linuxPackages_hardened.bbswitch <https://gist.github.com/7a31451ae49658525543421fccaa25b0> (linuxPackages_latest_hardened.bbswitch)
- linuxPackages_hardened.bcc <https://gist.github.com/8b63db6bc96a7aa4f6b4f2f522e6f722> (linuxPackages_latest_hardened.bcc)
- linuxPackages_hardened.bpftrace <https://gist.github.com/02724170ddfb777e5bf0a64b471c0e75> (linuxPackages_latest_hardened.bpftrace)
- linuxPackages_hardened.broadcom_sta <https://gist.github.com/6aba306c6df73dd6cf8a6379fc92f61e> (linuxPackages_latest_hardened.broadcom_sta)
- linuxPackages_hardened.can-isotp <https://gist.github.com/a0049b0665131322ad3012d90001eb56> (linuxPackages_latest_hardened.can-isotp)
- linuxPackages_hardened.chipsec <https://gist.github.com/61eee2b63902d0114a98b401426f70ae> (linuxPackages_latest_hardened.chipsec)
- linuxPackages_hardened.cryptodev <https://gist.github.com/fac314882e07a267480bb298a18598bb> (linuxPackages_latest_hardened.cryptodev)
- linuxPackages_hardened.ddcci-driver <https://gist.github.com/27e495c6e060567c800b1e8f427efc8c> (linuxPackages_latest_hardened.ddcci-driver)
- linuxPackages_hardened.digimend <https://gist.github.com/be86f0f0333da6bc3bab6662f5bacd89> (linuxPackages_latest_hardened.digimend)
- linuxPackages_hardened.ena <https://gist.github.com/56a2b1465c8cbfe3e7a70b6308a9fc0e> (linuxPackages_latest_hardened.ena)
- linuxPackages_hardened.evdi <https://gist.github.com/ed20458029654406ef881f1185a4d8af> (linuxPackages_latest_hardened.evdi)
- linuxPackages_hardened.facetimehd <https://gist.github.com/2b4004c4337e8d186f1ee32f05cf9b16> (linuxPackages_latest_hardened.facetimehd)
- linuxPackages_hardened.fwts-efi-runtime <https://gist.github.com/9f811536525551e4667a2637a49b38b3> (linuxPackages_latest_hardened.fwts-efi-runtime)
- linuxPackages_hardened.gcadapter-oc-kmod <https://gist.github.com/91023eeae994aab3fbd6400fee212eba> (linuxPackages_latest_hardened.gcadapter-oc-kmod)
- linuxPackages_hardened.hid-nintendo <https://gist.github.com/e798d27985820a0c425c3eeeffff969a> (linuxPackages_latest_hardened.hid-nintendo)
- linuxPackages_hardened.isgx <https://gist.github.com/a63a59e417ba3a5601eb05059dee50b3> (linuxPackages_latest_hardened.isgx)
- linuxPackages_hardened.it87 <https://gist.github.com/eda7c0cfd781a249616ea89c5be50241> (linuxPackages_latest_hardened.it87)
- linuxPackages_hardened.ixgbevf <https://gist.github.com/3903fd8a17e4e2f9b4324603244983d5> (linuxPackages_latest_hardened.ixgbevf)
- linuxPackages_hardened.jool <https://gist.github.com/b33497d8a331d4e6c8c7f21e02502bd8> (linuxPackages_latest_hardened.jool)
- linux_hardened <https://gist.github.com/2df08e979c3813ca86da7efa683047dd> (linuxPackages_hardened.kernel ,linux_latest_hardened)
- linuxPackages_hardened.lttng-modules <https://gist.github.com/a2abd3525e0c48d483513250160a8823> (linuxPackages_latest_hardened.lttng-modules)
- linuxPackages_hardened.mba6x_bl <https://gist.github.com/7d3cd9de36bb01b7d0bd790d4ad92b8e> (linuxPackages_latest_hardened.mba6x_bl)
- linuxPackages_hardened.mbp2018-bridge-drv <https://gist.github.com/147d62be35f01faaf80e991d4a9ed5d4> (linuxPackages_latest_hardened.mbp2018-bridge-drv)
- linuxPackages_hardened.mwprocapture <https://gist.github.com/38e599669b352be7796d7b14478cdff6> (linuxPackages_latest_hardened.mwprocapture)
- linuxPackages_hardened.mxu11x0 <https://gist.github.com/0a083b8172c45339e4b775d8427bfedb> (linuxPackages_latest_hardened.mxu11x0)
- linuxPackages_hardened.ndiswrapper <https://gist.github.com/6ccdd46d0fecc5f15e7ba23ae9c412a0> (linuxPackages_latest_hardened.ndiswrapper)
- linuxPackages_hardened.netatop <https://gist.github.com/7bf74d9bb76d08f459db8fa6e9ec897a> (linuxPackages_latest_hardened.netatop)
- linuxPackages_hardened.nvidia_x11 <https://gist.github.com/45c55924bc62e1d9e78dc2948a766f91> (linuxPackages_latest_hardened.nvidia_x11)
- linuxPackages_hardened.nvidia_x11_beta <https://gist.github.com/187b4141dc861d528bf7f43373fba615> (linuxPackages_latest_hardened.nvidia_x11_beta)
- linuxPackages_hardened.nvidia_x11_legacy340 <https://gist.github.com/d20e31af8c669e7abe5f3775f243ca5e> (linuxPackages_latest_hardened.nvidia_x11_legacy340)
- linuxPackages_hardened.nvidia_x11_legacy390 <https://gist.github.com/2d89ac44c3d0e094e26941fd5bfa67fc> (linuxPackages_latest_hardened.nvidia_x11_legacy390)
- linuxPackages_hardened.nvidia_x11_vulkan_beta <https://gist.github.com/833e5ee66c367c84f0d9e9a9d025ba8e> (linuxPackages_latest_hardened.nvidia_x11_vulkan_beta)
- linuxPackages_hardened.nvidiabl <https://gist.github.com/cead5e01f8f519773fe98d461fb8f336> (linuxPackages_latest_hardened.nvidiabl)
- linuxPackages_hardened.oci-seccomp-bpf-hook <https://gist.github.com/5e4234d55894feb906f128d569b1a894> (linuxPackages_latest_hardened.oci-seccomp-bpf-hook)
- linuxPackages_hardened.openafs <https://gist.github.com/405c93a998e558e4e7e2cb9b2627ef7d> (linuxPackages_hardened.openafs_1_8 ,linuxPackages_latest_hardened.openafs ,linuxPackages_latest_hardened.openafs_1_8)
- linuxPackages_hardened.openafs_1_9 <https://gist.github.com/663135927b89b880b4fe857941936c41> (linuxPackages_latest_hardened.openafs_1_9)
- linuxPackages_hardened.openrazer <https://gist.github.com/05c88d37e5e79742fb00629d0ff264d8> (linuxPackages_latest_hardened.openrazer)
- linuxPackages_hardened.phc-intel <https://gist.github.com/fd832aad8b4bd92a8842b5419f898693> (linuxPackages_latest_hardened.phc-intel)
- linuxPackages_hardened.r8125 <https://gist.github.com/60c45ba3cb3220bd897e627f1bf0f717> (linuxPackages_latest_hardened.r8125)
- linuxPackages_hardened.r8168 <https://gist.github.com/be4909516274de905c18b141a66a680b> (linuxPackages_latest_hardened.r8168)
- linuxPackages_hardened.rtl8192eu <https://gist.github.com/cd032ee3740a4dc6be8d625cbaa0ec5c> (linuxPackages_latest_hardened.rtl8192eu)
- linuxPackages_hardened.rtl8723bs <https://gist.github.com/b0b6d972707c26f391a2f79ab0ae3557> (linuxPackages_latest_hardened.rtl8723bs)
- linuxPackages_hardened.rtl8812au <https://gist.github.com/6cd2d96ae0a430ea33082df1a26acfb6> (linuxPackages_latest_hardened.rtl8812au)
- linuxPackages_hardened.rtl8814au <https://gist.github.com/0e5d42fc3c1c482498b23962fa9af4fc> (linuxPackages_latest_hardened.rtl8814au)
- linuxPackages_hardened.rtl8821au <https://gist.github.com/604d522d6a174770c2b4c81f6a0252d1> (linuxPackages_latest_hardened.rtl8821au)
- linuxPackages_hardened.rtl8821ce <https://gist.github.com/580ea6f6e796466da4699ddda7a1edf2> (linuxPackages_latest_hardened.rtl8821ce)
- linuxPackages_hardened.rtl8821cu <https://gist.github.com/13ed2b9e16d197539131c135de85aba0> (linuxPackages_latest_hardened.rtl8821cu)
- linuxPackages_hardened.rtl88x2bu <https://gist.github.com/218868ae53f564c4a811cc6f37ac25a0> (linuxPackages_latest_hardened.rtl88x2bu)
- linuxPackages_hardened.rtl88xxau-aircrack <https://gist.github.com/8900ae0cb331d93c20f2a934081af4a0> (linuxPackages_latest_hardened.rtl88xxau-aircrack)
- linuxPackages_hardened.rtw88 <https://gist.github.com/c283454e24a0ed89dc6d1a9ba800d2c0> (linuxPackages_hardened.rtlwifi_new ,linuxPackages_latest_hardened.rtlwifi_new ,linuxPackages_latest_hardened.rtw88)
- linuxPackages_hardened.rtw89 <https://gist.github.com/f52e6e9d679cb51345c104df787cbb01> (linuxPackages_latest_hardened.rtw89)
- linuxPackages_hardened.sch_cake <https://gist.github.com/fc3627fd13c480e4f8bc4e5d66b81ba2> (linuxPackages_latest_hardened.sch_cake)
- linuxPackages_hardened.sysdig <https://gist.github.com/176da23675fca2e0499377f2c7b2a3ce> (linuxPackages_latest_hardened.sysdig)
- linuxPackages_hardened.system76 <https://gist.github.com/ce782f3e4cc0521a9a4cf9947332d349> (linuxPackages_latest_hardened.system76)
- linuxPackages_hardened.system76-acpi <https://gist.github.com/58a7ebe6d550add557c27cb92c1fb27d> (linuxPackages_latest_hardened.system76-acpi)
- linuxPackages_hardened.system76-io <https://gist.github.com/da5e87efbf9194b73b32f7f9b3aebe8e> (linuxPackages_latest_hardened.system76-io)
- linuxPackages_hardened.systemtap <https://gist.github.com/8b3dc45c845f613a1f7633c8a1f390fe> (linuxPackages_latest_hardened.systemtap)
- linuxPackages_hardened.tbs <https://gist.github.com/84fb26933a86d425abd0d5fc9d7a2d11> (linuxPackages_latest_hardened.tbs)
- linuxPackages_hardened.tp_smapi <https://gist.github.com/24967f5fe8c0b4b0889a027ffd813035> (linuxPackages_latest_hardened.tp_smapi)
- linuxPackages_hardened.tuxedo-keyboard <https://gist.github.com/ba42288d771e28d463a80d0a2a321a19> (linuxPackages_latest_hardened.tuxedo-keyboard)
- linuxPackages_hardened.v4l2loopback <https://gist.github.com/8351be001f2b76a300979b908febe041> (linuxPackages_latest_hardened.v4l2loopback)
- linuxPackages_hardened.v86d <https://gist.github.com/7de38f29310bac5d87df3c7caf199773> (linuxPackages_latest_hardened.v86d)
- linuxPackages_hardened.vendor-reset <https://gist.github.com/302164ebb714ae451d850aaf07cb9ccc> (linuxPackages_latest_hardened.vendor-reset)
- linuxPackages_hardened.vhba <https://gist.github.com/1cd415e5a03a6161e3bfa702300b0baf> (linuxPackages_latest_hardened.vhba)
- linuxPackages_hardened.virtualbox <https://gist.github.com/2c79dfd29785e17ea279986bce963021> (linuxPackages_latest_hardened.virtualbox)
- linuxPackages_hardened.virtualboxGuestAdditions <https://gist.github.com/3ef8c8fdb873ebedd2dc2083ef03e200> (linuxPackages_latest_hardened.virtualboxGuestAdditions)
- linuxPackages_hardened.xpadneo <https://gist.github.com/56975c08402df67c74724b504384c8ed> (linuxPackages_latest_hardened.xpadneo)
- linuxPackages_hardened.zenpower <https://gist.github.com/adbbfad5ac72eb31e5cc43b4c30196f9> (linuxPackages_latest_hardened.zenpower)
- linuxPackages_hardened.zfs <https://gist.github.com/7a03bf3dbd733d19484f87913e4dabbb> (linuxPackages_hardened.zfsStable ,linuxPackages_latest_hardened.zfs ,linuxPackages_latest_hardened.zfsStable)
- linuxPackages_hardened.zfsUnstable <https://gist.github.com/7a8a687c5b0e2198e3a67b52d4d87efa> (linuxPackages_latest_hardened.zfsUnstable)

  1 package skipped due to time constraints:

- linuxPackages_hardened.dpdk-kmods (linuxPackages_latest_hardened.dpdk-kmods)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
