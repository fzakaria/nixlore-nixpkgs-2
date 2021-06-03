From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod: 5.12.8 -> 5.12.10
Date: Thu, 03 Jun 2021 21:35:11 +0000
Message-ID: <125553.c854195972@nixpkgs.nixlore.dev>
In-Reply-To: <125553@nixpkgs.nixlore.dev>
References: <125553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125553#issuecomment-854195972
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125553` at c19dcc22 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  44 packages failed to build:

- linuxPackages_xanmod.acpi_call <https://gist.github.com/2b704cced38318d3e27a75e7d88a89e0>
- linuxPackages_xanmod.akvcam <https://gist.github.com/3369453f7904ce75c1d6ec85180b000e>
- linuxPackages_xanmod.anbox <https://gist.github.com/1992e783c4e1fffec9f6aa68be5ab0be>
- linuxPackages_xanmod.batman_adv <https://gist.github.com/d7703b627b6d9f841369d2f37bf23be6>
- linuxPackages_xanmod.bcc <https://gist.github.com/22f63fef15681e04dcd5353facc2f498>
- linuxPackages_xanmod.can-isotp <https://gist.github.com/94a8cf0fdb15feeb6dbc2a964164b986>
- linuxPackages_xanmod.cryptodev <https://gist.github.com/0565c38cd49c27c5bcec3bb02d56fbc7>
- linuxPackages_xanmod.ddcci-driver <https://gist.github.com/ed5d5bd7828c840f8c460af17b0fa812>
- linuxPackages_xanmod.digimend <https://gist.github.com/230af1b17c2351553cb25ca0e612e667>
- linuxPackages_xanmod.ena <https://gist.github.com/e0d0d66dfeba0ad69a67b9b5bed25e39>
- linuxPackages_xanmod.evdi <https://gist.github.com/4080869f9548e5040cdbed76acbc5b78>
- linuxPackages_xanmod.fwts-efi-runtime <https://gist.github.com/a4c5d2e4a85f41fd2b62bf80ef87229d>
- linuxPackages_xanmod.gcadapter-oc-kmod <https://gist.github.com/4588c1a51f307927e2c97fba5e5c9035>
- linuxPackages_xanmod.hid-nintendo <https://gist.github.com/3a226f4bf1a0debaf8f0b17ad8475afa>
- linuxPackages_xanmod.jool <https://gist.github.com/1baf39e7c455af6922b7b85b4d8b5331>
- linux_xanmod <https://gist.github.com/cb3554d3dd7ac12c3b393f10a63bf63b> (linuxPackages_xanmod.kernel)
- linuxPackages_xanmod.lttng-modules <https://gist.github.com/4e3027af8f4285abe4687f5b031fc5bc>
- linuxPackages_xanmod.mba6x_bl <https://gist.github.com/c23f057529861638aa409da72caceaed>
- linuxPackages_xanmod.mbp2018-bridge-drv <https://gist.github.com/fd3bfc19bf407ec7923163685f021eb0>
- linuxPackages_xanmod.mwprocapture <https://gist.github.com/8baa0a8d26ef417ca84df10a1194b612>
- linuxPackages_xanmod.mxu11x0 <https://gist.github.com/d1a1ae345ba6b1f0cd93ce78a52fbb71>
- linuxPackages_xanmod.netatop <https://gist.github.com/39404232674a9102ab6b72a30cb6d55b>
- linuxPackages_xanmod.oci-seccomp-bpf-hook <https://gist.github.com/59c16aa77979faaf6e4ac4b871dd18c7>
- linuxPackages_xanmod.openafs <https://gist.github.com/471d8e11cbbcf313375b935a9ef6bc26> (linuxPackages_xanmod.openafs_1_8)
- linuxPackages_xanmod.openafs_1_9 <https://gist.github.com/dc95e4daad9e9cf373ef2060849ec592>
- linuxPackages_xanmod.openrazer <https://gist.github.com/95df1afc200b0f358a0984fe6bc70998>
- linuxPackages_xanmod.perf <https://gist.github.com/a554fbc76db716571439c9ad83dfcf2e>
- linuxPackages_xanmod.r8125 <https://gist.github.com/d5fe589e013b218cb6edad1694579036>
- linuxPackages_xanmod.r8168 <https://gist.github.com/dc761d3f3589d2f2543a0096851c608d>
- linuxPackages_xanmod.rtl8192eu <https://gist.github.com/2fc1ac1556f7fbd0daa90373cc85c603>
- linuxPackages_xanmod.rtl8723bs <https://gist.github.com/859164aaf3b8d86886e4bae6c6d1319e>
- linuxPackages_xanmod.rtl8812au <https://gist.github.com/0f8e112ca8055040626ea6c54e367598>
- linuxPackages_xanmod.rtl8821ce <https://gist.github.com/23a107810f05bd9088784f54c58ec942>
- linuxPackages_xanmod.rtl8821cu <https://gist.github.com/91b3e1c668bc6c015efaf86d1a86dcc2>
- linuxPackages_xanmod.rtl88x2bu <https://gist.github.com/4ef7d7f3ba1e0abfa5c7951a782003df>
- linuxPackages_xanmod.rtw88 <https://gist.github.com/51182a29fb7fc213722de3f3226b0104> (linuxPackages_xanmod.rtlwifi_new)
- linuxPackages_xanmod.sch_cake <https://gist.github.com/53fa3779515aa1097f4b669d94c1acd3>
- linuxPackages_xanmod.systemtap <https://gist.github.com/b280a2d7dce9753a4d82a516c7167e66>
- linuxPackages_xanmod.tuxedo-keyboard <https://gist.github.com/5137cc51498a23629ee08733ef556f4c>
- linuxPackages_xanmod.v4l2loopback <https://gist.github.com/3c6172554aa3a2be44e6e94578c19881>
- linuxPackages_xanmod.vhba <https://gist.github.com/d15ed97d78c5c536c83d3d988a9bfcba>
- linuxPackages_xanmod.xpadneo <https://gist.github.com/4c07d0d4279e35c15abb374ddc67c85a>
- linuxPackages_xanmod.zfs <https://gist.github.com/6ac0dfb030a3ddd8d113cb5bf42d3c2e> (linuxPackages_xanmod.zfsStable)
- linuxPackages_xanmod.zfsUnstable <https://gist.github.com/1ade4b2b7870dd2773d59ea6af0f5563>

  1 package skipped due to time constraints:

- linuxPackages_xanmod.dpdk

  4 packages built successfully:

- linuxPackages_xanmod.cpupower
- linuxPackages_xanmod.hyperv-daemons
- linuxPackages_xanmod.tmon
- linuxPackages_xanmod.usbip

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
