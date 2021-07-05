From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] linux_xanmod: 5.12.13 -> 5.13.0
Date: Mon, 05 Jul 2021 11:34:23 +0000
Message-ID: <129315.c874042829@nixpkgs.nixlore.dev>
In-Reply-To: <129315@nixpkgs.nixlore.dev>
References: <129315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129315#issuecomment-874042829
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129315` at e483e83c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  73 packages failed to build:

- linuxPackages_xanmod.acpi_call <https://gist.github.com/57c34bc2fbf447fb5005a4a54629ae9d>
- linuxPackages_xanmod.akvcam <https://gist.github.com/f3f0394c2f22bbf2ab131e1fc30aa017>
- linuxPackages_xanmod.amdgpu-pro <https://gist.github.com/b210a3f0119bba3050c3d8657306b3f9>
- linuxPackages_xanmod.anbox <https://gist.github.com/894d482c8054a0af3368345505b9b28e>
- linuxPackages_xanmod.asus-wmi-sensors <https://gist.github.com/94c57cb8872c13bfb3a26398bd1997b8>
- linuxPackages_xanmod.batman_adv <https://gist.github.com/999af3a720aad4a235b7b3c5ee0f80aa>
- linuxPackages_xanmod.bbswitch <https://gist.github.com/238b04c89045fc9fa378ca336c89cc00>
- linuxPackages_xanmod.bcc <https://gist.github.com/daafdc1a39e38eb33eb53a4267d263df>
- linuxPackages_xanmod.bpftrace <https://gist.github.com/1204024a0c706890f108af71585b6395>
- linuxPackages_xanmod.broadcom_sta <https://gist.github.com/04e9ec9e519329585fc026e67b13279b>
- linuxPackages_xanmod.can-isotp <https://gist.github.com/a1fb060778a349ddb4a5a2fb0b4ffecb>
- linuxPackages_xanmod.chipsec <https://gist.github.com/dc977d6c35ddc9ca21ac45c6a413879d>
- linuxPackages_xanmod.cryptodev <https://gist.github.com/a85c6ced2ec7d10fd11242e8bdabc722>
- linuxPackages_xanmod.ddcci-driver <https://gist.github.com/38aefed9fcccf5c70e1070b269ecc522>
- linuxPackages_xanmod.digimend <https://gist.github.com/cb7ae285ea5870e59c0f479a3819f78a>
- linuxPackages_xanmod.ena <https://gist.github.com/8dc5f7880f36b1a61f80e7871510c556>
- linuxPackages_xanmod.evdi <https://gist.github.com/c785ff1085fd8f884273919a58dfc382>
- linuxPackages_xanmod.facetimehd <https://gist.github.com/5a256925cded93a6a8186562ba6d46c2>
- linuxPackages_xanmod.fwts-efi-runtime <https://gist.github.com/c1030c23293fa432e979ec92f7a96986>
- linuxPackages_xanmod.gcadapter-oc-kmod <https://gist.github.com/68bac0396fc316c8b7bc4b7310c48dac>
- linuxPackages_xanmod.hid-nintendo <https://gist.github.com/300b7aa9616f75ea6b56807c4ed88dc8>
- linuxPackages_xanmod.isgx <https://gist.github.com/965c0872bb5b808ada6d0dcd5c79af33>
- linuxPackages_xanmod.it87 <https://gist.github.com/92f48b4ff531e02050baea8e5b9d780f>
- linuxPackages_xanmod.ixgbevf <https://gist.github.com/dbaa6e27d1774bbd4a9dd1cc1b45fd10>
- linuxPackages_xanmod.jool <https://gist.github.com/d9f35d6a41e39e703146177cbf4f863d>
- linux_xanmod <https://gist.github.com/36ce565d2b9f8618b304aa4bd10de149> (linuxPackages_xanmod.kernel)
- linuxPackages_xanmod.lttng-modules <https://gist.github.com/f8a4bd44f7db68bb679198db71114ac2>
- linuxPackages_xanmod.mba6x_bl <https://gist.github.com/2609d7639f90a3abec85d51cf0ca8bfb>
- linuxPackages_xanmod.mbp2018-bridge-drv <https://gist.github.com/4665191e20004fd7b73b828f6db1b1c7>
- linuxPackages_xanmod.mwprocapture <https://gist.github.com/6d2e56bcfee2704a30987dd5240225bc>
- linuxPackages_xanmod.mxu11x0 <https://gist.github.com/2cc7482acb65464ca05499e6ff1411d0>
- linuxPackages_xanmod.ndiswrapper <https://gist.github.com/52a08433f51c149e318f4e1ade8d743c>
- linuxPackages_xanmod.netatop <https://gist.github.com/3cf84fc83697db3b11ae2746617916ef>
- linuxPackages_xanmod.nvidia_x11 <https://gist.github.com/1db5d61f893a783c801eef0170643d2b>
- linuxPackages_xanmod.nvidia_x11_beta <https://gist.github.com/42ad8e0bd4e96c404aa53d3feb3709a1>
- linuxPackages_xanmod.nvidia_x11_legacy340 <https://gist.github.com/d32232e26846268252278ec9ef1a4418>
- linuxPackages_xanmod.nvidia_x11_legacy390 <https://gist.github.com/070814a8649344bcb4dcb395730056ad>
- linuxPackages_xanmod.nvidia_x11_vulkan_beta <https://gist.github.com/fe2f0640342b3fe00ee93a77774f32c7>
- linuxPackages_xanmod.nvidiabl <https://gist.github.com/7be01ea707f15230b366ecc93022c6aa>
- linuxPackages_xanmod.oci-seccomp-bpf-hook <https://gist.github.com/79c6207af626e781cb7e97b35536a652>
- linuxPackages_xanmod.openrazer <https://gist.github.com/71a6eb3c4e9f14b150a9f893ad26e131>
- linuxPackages_xanmod.perf <https://gist.github.com/7cadc6b3a9a6d0510e4111549c9e854d>
- linuxPackages_xanmod.phc-intel <https://gist.github.com/735a82673913e24fa2c3910467f94556>
- linuxPackages_xanmod.r8125 <https://gist.github.com/e9e9cbe4b9babb594a84ac35cd061e57>
- linuxPackages_xanmod.r8168 <https://gist.github.com/f1c7acf86e952272e53c08f4363dd7d0>
- linuxPackages_xanmod.rtl8192eu <https://gist.github.com/2f593f318d97383b641aab60bc27442e>
- linuxPackages_xanmod.rtl8723bs <https://gist.github.com/bef155c2f95a8399642f0e7a68132401>
- linuxPackages_xanmod.rtl8812au <https://gist.github.com/67c34076abcc40d766da5db48a875469>
- linuxPackages_xanmod.rtl8814au <https://gist.github.com/4bb55bab92c7c9dd0ad2518beda19097>
- linuxPackages_xanmod.rtl8821au <https://gist.github.com/dc3a34ca7df15f867e0db34e070e1c14>
- linuxPackages_xanmod.rtl8821ce <https://gist.github.com/0556dab07167039079666dfd910fc336>
- linuxPackages_xanmod.rtl8821cu <https://gist.github.com/75c1ea6ff03b9de745ed890a725f692a>
- linuxPackages_xanmod.rtl88x2bu <https://gist.github.com/7c1cafc6dc36295a258ce9bb5c7ab64f>
- linuxPackages_xanmod.rtl88xxau-aircrack <https://gist.github.com/5e30e3ad4827ac9d40513ad5f36a805b>
- linuxPackages_xanmod.rtw88 <https://gist.github.com/237a7981352ba205adabed3d9740c49b> (linuxPackages_xanmod.rtlwifi_new)
- linuxPackages_xanmod.sch_cake <https://gist.github.com/08cb55fa539192864daad9ac88d14568>
- linuxPackages_xanmod.sysdig <https://gist.github.com/d4641ec10809b80c58a86b9903d68b87>
- linuxPackages_xanmod.system76 <https://gist.github.com/d5a0ad12450297bf6e2b9da57718dde6>
- linuxPackages_xanmod.system76-acpi <https://gist.github.com/3a96ffadccc87d1505a6465cc4c689db>
- linuxPackages_xanmod.system76-io <https://gist.github.com/02104443adcbcc90564948b66755a59b>
- linuxPackages_xanmod.systemtap <https://gist.github.com/a9cf83dfe93710360b4d230812d74309>
- linuxPackages_xanmod.tbs <https://gist.github.com/ea6c9f6ff19b76b6ebde7c924db3afe9>
- linuxPackages_xanmod.tp_smapi <https://gist.github.com/1a4b5aedf61eab0b3b1f59acb31687d9>
- linuxPackages_xanmod.tuxedo-keyboard <https://gist.github.com/88e8f0c563cff8afb21ff10632bb7c89>
- linuxPackages_xanmod.v4l2loopback <https://gist.github.com/95232432938ca12e1ffa2d440a7cb862>
- linuxPackages_xanmod.v86d <https://gist.github.com/72a7b2cce7e590a409b322d204d87b93>
- linuxPackages_xanmod.vendor-reset <https://gist.github.com/9690fd81efdc96992bb94c2e8f1525e1>
- linuxPackages_xanmod.vhba <https://gist.github.com/fa390e552afde5f9854d88f2f11902e6>
- linuxPackages_xanmod.virtualboxGuestAdditions <https://gist.github.com/6eae1a4e79dafa5630a349a08d1244fb>
- linuxPackages_xanmod.xpadneo <https://gist.github.com/d60fffb9b6570f7de958427386e25628>
- linuxPackages_xanmod.zenpower <https://gist.github.com/cab9e0fe398094f0a1e66e584d65f82f>
- linuxPackages_xanmod.zfs <https://gist.github.com/71e6b00557ec4c80bb94e66fcf58d2f5> (linuxPackages_xanmod.zfsStable)
- linuxPackages_xanmod.zfsUnstable <https://gist.github.com/45add14c9e1989d983a24456995039df>

  4 packages skipped due to time constraints:

- linuxPackages_xanmod.dpdk-kmods
- linuxPackages_xanmod.openafs (linuxPackages_xanmod.openafs_1_8)
- linuxPackages_xanmod.openafs_1_9
- linuxPackages_xanmod.virtualbox

  8 packages built successfully:

- linuxPackages_xanmod.cpupower
- linuxPackages_xanmod.hyperv-daemons
- linuxPackages_xanmod.intel-speed-select
- linuxPackages_xanmod.ply
- linuxPackages_xanmod.tmon
- linuxPackages_xanmod.turbostat
- linuxPackages_xanmod.usbip
- linuxPackages_xanmod.x86_energy_perf_policy

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 129315` at e483e83c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  44 packages failed to build:

- linuxPackages_xanmod.acpi_call <https://gist.github.com/7f598787652ce6e86f84ae48e334877e>
- linuxPackages_xanmod.akvcam <https://gist.github.com/f03a3d9736024f104130e9a926d7ae56>
- linuxPackages_xanmod.anbox <https://gist.github.com/ed3e0d9865802dec4beb42060aa5f8ef>
- linuxPackages_xanmod.batman_adv <https://gist.github.com/0b35c2b2af499235aea115cec47f0323>
- linuxPackages_xanmod.bcc <https://gist.github.com/ddcdcdac6c09181459109a46b3e8c9ff>
- linuxPackages_xanmod.can-isotp <https://gist.github.com/70983a5ccc39152a3f278acb33753ba9>
- linuxPackages_xanmod.cryptodev <https://gist.github.com/e60f4570ce82c68cb9ac82bfa899ec94>
- linuxPackages_xanmod.ddcci-driver <https://gist.github.com/c73e38f5417549496296393d949969be>
- linuxPackages_xanmod.digimend <https://gist.github.com/b3bf39c6ba31c3aed3370c6a998ada85>
- linuxPackages_xanmod.ena <https://gist.github.com/23a58e76e24cb1b5603420c13e9192c7>
- linuxPackages_xanmod.evdi <https://gist.github.com/07f1dd1443ac9785151abfbf06d3dc1f>
- linuxPackages_xanmod.fwts-efi-runtime <https://gist.github.com/1e279be025de638860c757e270ea4b61>
- linuxPackages_xanmod.gcadapter-oc-kmod <https://gist.github.com/4e37d3e6ab8d3fd3182fa7014eba23b4>
- linuxPackages_xanmod.hid-nintendo <https://gist.github.com/f7af93225182e65424c6789a8d11e3ee>
- linuxPackages_xanmod.jool <https://gist.github.com/cffe42106efd5b2d8704167445fb8fe7>
- linux_xanmod <https://gist.github.com/daceb87a585124d26c907321dcd153c4> (linuxPackages_xanmod.kernel)
- linuxPackages_xanmod.lttng-modules <https://gist.github.com/ed37dbc8c06845ed5acb4ac6b97d7434>
- linuxPackages_xanmod.mba6x_bl <https://gist.github.com/18120b2d2e1530bda3b775372b1897ea>
- linuxPackages_xanmod.mbp2018-bridge-drv <https://gist.github.com/17c59c831c06274b345fe1dd301b6633>
- linuxPackages_xanmod.mwprocapture <https://gist.github.com/561ae837a5124e5d1a78bdf7dc08e8dd>
- linuxPackages_xanmod.mxu11x0 <https://gist.github.com/d7d5d4621bc278bc2cc09129ea8f30a2>
- linuxPackages_xanmod.netatop <https://gist.github.com/45d36c00af35540e3668392be1c7f443>
- linuxPackages_xanmod.oci-seccomp-bpf-hook <https://gist.github.com/09fe93b91e1d37089ee5b1800ebf70d2>
- linuxPackages_xanmod.openafs <https://gist.github.com/a075b0f61f64d7f68220769b1686186e> (linuxPackages_xanmod.openafs_1_8)
- linuxPackages_xanmod.openafs_1_9 <https://gist.github.com/9b09aaa620267fef0272b07a90e94a89>
- linuxPackages_xanmod.openrazer <https://gist.github.com/de0e6d08d2f7d18be54ec7f9b0b5a948>
- linuxPackages_xanmod.perf <https://gist.github.com/c2f1c3844544f764bd2042b11fd4aa82>
- linuxPackages_xanmod.r8125 <https://gist.github.com/fcf64d30be194f6fe0de062426223935>
- linuxPackages_xanmod.r8168 <https://gist.github.com/243d8a1e9f7d9ef1cd88e1d543de6053>
- linuxPackages_xanmod.rtl8192eu <https://gist.github.com/6624e13f125db790b01b209e43c357fa>
- linuxPackages_xanmod.rtl8723bs <https://gist.github.com/6a971f4b225dee384934e9fb4b154826>
- linuxPackages_xanmod.rtl8812au <https://gist.github.com/0468d5363c7986d26a51c08630b55333>
- linuxPackages_xanmod.rtl8821ce <https://gist.github.com/da896e13329195f45fa95b99d3b13ccc>
- linuxPackages_xanmod.rtl8821cu <https://gist.github.com/6fb489c71ff23e7de58a18a1372f5acf>
- linuxPackages_xanmod.rtl88x2bu <https://gist.github.com/0df7073ab0d679e94e7b29df65f1c8c9>
- linuxPackages_xanmod.rtw88 <https://gist.github.com/0e4f8b42a3f24908894643a3418e7180> (linuxPackages_xanmod.rtlwifi_new)
- linuxPackages_xanmod.sch_cake <https://gist.github.com/dfc83e9e06c53cd18acc5c3760e968d1>
- linuxPackages_xanmod.systemtap <https://gist.github.com/05d8d12b3eade8137023f9c7a68502c0>
- linuxPackages_xanmod.tuxedo-keyboard <https://gist.github.com/bd38667fe6c480c6233d90fb1c6af2df>
- linuxPackages_xanmod.v4l2loopback <https://gist.github.com/e28f0feb26ea54312476d3b7b3937618>
- linuxPackages_xanmod.vhba <https://gist.github.com/082bff06fa966150eaf9b5445acc2cad>
- linuxPackages_xanmod.xpadneo <https://gist.github.com/c41b0b68e66d0cf150d39433000a7f9e>
- linuxPackages_xanmod.zfs <https://gist.github.com/7f45237b8e6cec1e346bac0447682d36> (linuxPackages_xanmod.zfsStable)
- linuxPackages_xanmod.zfsUnstable <https://gist.github.com/f48d338c79823acaaac13c1feba5243f>

  1 package skipped due to time constraints:

- linuxPackages_xanmod.dpdk-kmods

  4 packages built successfully:

- linuxPackages_xanmod.cpupower
- linuxPackages_xanmod.hyperv-daemons
- linuxPackages_xanmod.tmon
- linuxPackages_xanmod.usbip

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
