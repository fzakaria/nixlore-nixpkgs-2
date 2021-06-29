From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Kernels 2021-06-28
Date: Tue, 29 Jun 2021 02:53:55 +0000
Message-ID: <128538.c870189732@nixpkgs.nixlore.dev>
In-Reply-To: <128538@nixpkgs.nixlore.dev>
References: <128538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128538#issuecomment-870189732
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128538` at a7343b09 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  78 packages failed to build:

- bumblebee <https://gist.github.com/1cc700c5c6fbcf2bd04c7f3472d010f1>
- crosvm <https://gist.github.com/d70f1f4ee7d2ac29b2dfffef9dc22c70>
- geekbench <https://gist.github.com/72a64a3f8f5b84a1356f24349d9c88c3>
- linux <https://gist.github.com/d92b2a77b3578c026050d4cfb631b336> (linuxPackages.kernel ,linuxPackages_5_10.kernel ,linux_5_10)
- linuxPackages.acpi_call <https://gist.github.com/0477cf6e96130de8188d58a62213c6f9> (linuxPackages_5_10.acpi_call)
- linuxPackages.akvcam <https://gist.github.com/d8cf5c9c14f91b4a81f1183c979c4294> (linuxPackages_5_10.akvcam)
- linuxPackages.amdgpu-pro <https://gist.github.com/4c80d0898fbdc8959d16fe81e4686eb5> (linuxPackages_5_10.amdgpu-pro)
- linuxPackages.anbox <https://gist.github.com/b18e8f99e277ceaa426725b65228c7b5> (linuxPackages_5_10.anbox)
- linuxPackages.apfs <https://gist.github.com/a9b4f8f30f1184550d9d095116bc38ea> (linuxPackages_5_10.apfs)
- linuxPackages.asus-wmi-sensors <https://gist.github.com/e3198cb7217de6c7ec9dbc357b1b4ae5> (linuxPackages_5_10.asus-wmi-sensors)
- linuxPackages.batman_adv <https://gist.github.com/fa07901c91f0d6527550cff1ec35a693> (linuxPackages_5_10.batman_adv)
- linuxPackages.bbswitch <https://gist.github.com/089e9b102d1f4536e60228c4b177c248> (linuxPackages_5_10.bbswitch)
- linuxPackages.bcc <https://gist.github.com/60972263762d64f73b9305749d82fcba> (linuxPackages_5_10.bcc)
- linuxPackages.bpftrace <https://gist.github.com/4b66ff1d314cbff71a49cfd1cfddd9a0> (linuxPackages_5_10.bpftrace)
- linuxPackages.broadcom_sta <https://gist.github.com/b8c2406ce3095d5866a406af6a025f9c> (linuxPackages_5_10.broadcom_sta)
- linuxPackages.can-isotp <https://gist.github.com/e6097dda15fa994495df9db192aadf23> (linuxPackages_5_10.can-isotp)
- linuxPackages.chipsec <https://gist.github.com/1ded8fca3c3f4650e6c982d4d5e27d6b> (linuxPackages_5_10.chipsec)
- linuxPackages.cryptodev <https://gist.github.com/18ff6ea179f8a1d9481eb59b12de2500> (linuxPackages_5_10.cryptodev)
- linuxPackages.ddcci-driver <https://gist.github.com/e91b26c4d0ee87bceae46a6593549e1d> (linuxPackages_5_10.ddcci-driver)
- linuxPackages.digimend <https://gist.github.com/1427496053001f32fbfd1686bbc083a8> (linuxPackages_5_10.digimend)
- linuxPackages.ena <https://gist.github.com/2cac296983edf59ed37145ea7504f948> (linuxPackages_5_10.ena)
- linuxPackages.evdi <https://gist.github.com/8bd1f1396938d95ae36ffe7af4a982b3> (linuxPackages_5_10.evdi)
- linuxPackages.facetimehd <https://gist.github.com/4f3b0fc1d6274b78c8ae18da94cb457c> (linuxPackages_5_10.facetimehd)
- linuxPackages.fwts-efi-runtime <https://gist.github.com/9427960e7a681a84a8416d3271940feb> (linuxPackages_5_10.fwts-efi-runtime)
- linuxPackages.gcadapter-oc-kmod <https://gist.github.com/9b2c4f2b71e6251c5f02ec2e75562156> (linuxPackages_5_10.gcadapter-oc-kmod)
- linuxPackages.hid-nintendo <https://gist.github.com/5ad38a7e2d2229d8437f3bda495485be> (linuxPackages_5_10.hid-nintendo)
- linuxPackages.isgx <https://gist.github.com/ff09b3611f40b56df68e7800dc6f9535> (linuxPackages_5_10.isgx)
- linuxPackages.it87 <https://gist.github.com/c05375893b19e1c9374d2b0e173f8705> (linuxPackages_5_10.it87)
- linuxPackages.ixgbevf <https://gist.github.com/da2db427ac9af43d2ace7ac9ce421a5e> (linuxPackages_5_10.ixgbevf)
- linuxPackages.jool <https://gist.github.com/6bd3c4ec8b70681a1cd26b88e77f402e> (linuxPackages_5_10.jool)
- linuxPackages.lttng-modules <https://gist.github.com/d4b2bc3d4790d1363df6d83f83376193> (linuxPackages_5_10.lttng-modules)
- linuxPackages.mba6x_bl <https://gist.github.com/794966aeb4e39e83b16b4834fb13f6c3> (linuxPackages_5_10.mba6x_bl)
- linuxPackages.mbp2018-bridge-drv <https://gist.github.com/ede00b42b318d4dc68b6cfcd54e98b1e> (linuxPackages_5_10.mbp2018-bridge-drv)
- linuxPackages.mwprocapture <https://gist.github.com/b6232d811106da5b607534798b3661d2> (linuxPackages_5_10.mwprocapture)
- linuxPackages.mxu11x0 <https://gist.github.com/6868d1ca53f7b206c4197bb9c3adf0cd> (linuxPackages_5_10.mxu11x0)
- linuxPackages.ndiswrapper <https://gist.github.com/075caecacd3924d9bd802258b24a62e6> (linuxPackages_5_10.ndiswrapper)
- linuxPackages.netatop <https://gist.github.com/d16dc4a6ae5b96dfd130c544d20d6348> (linuxPackages_5_10.netatop)
- linuxPackages.nvidia_x11 <https://gist.github.com/1df94e7e77d65d7733a992288c1f9452> (linuxPackages_5_10.nvidia_x11)
- linuxPackages.nvidia_x11_beta <https://gist.github.com/7b11074d72516adcb565796e6af11683> (linuxPackages_5_10.nvidia_x11_beta)
- linuxPackages.nvidia_x11_legacy340 <https://gist.github.com/998ffd0843ab409bc432ec474f313259> (linuxPackages_5_10.nvidia_x11_legacy340)
- linuxPackages.nvidia_x11_legacy390 <https://gist.github.com/09468ca09c49802f0630a7e3d5b78db4> (linuxPackages_5_10.nvidia_x11_legacy390)
- linuxPackages.nvidia_x11_vulkan_beta <https://gist.github.com/7b6ec44e5611092c71d6bb9f3822ee44> (linuxPackages_5_10.nvidia_x11_vulkan_beta)
- linuxPackages.nvidiabl <https://gist.github.com/4aa507fa203d48a38e16ee911436fd91> (linuxPackages_5_10.nvidiabl)
- linuxPackages.oci-seccomp-bpf-hook <https://gist.github.com/ffc01d6540c75b3a4b045bd0c0f9c2b1> (linuxPackages_5_10.oci-seccomp-bpf-hook)
- linuxPackages.openrazer <https://gist.github.com/963dcee61ab4fbd16f3b8a085e3674c5> (linuxPackages_5_10.openrazer)
- linuxPackages.phc-intel <https://gist.github.com/9ae40735e94a39ed479cde7afaf4e8da> (linuxPackages_5_10.phc-intel)
- linuxPackages.r8125 <https://gist.github.com/676183e7af6c6c2be74114e5179c7963> (linuxPackages_5_10.r8125)
- linuxPackages.r8168 <https://gist.github.com/7a9236ec87a266dcfdfe5dfab96b1305> (linuxPackages_5_10.r8168)
- linuxPackages.rtl8188eus-aircrack <https://gist.github.com/70413f44bf894a2df2994438a1b8d7fa> (linuxPackages_5_10.rtl8188eus-aircrack)
- linuxPackages.rtl8192eu <https://gist.github.com/f17ad864293081ecb19a292d62c85d0d> (linuxPackages_5_10.rtl8192eu)
- linuxPackages.rtl8723bs <https://gist.github.com/c5b88aa637a7de299eb2d41e56d5cbd0> (linuxPackages_5_10.rtl8723bs)
- linuxPackages.rtl8812au <https://gist.github.com/8e4b4c3fc1972e966d4f793aedb2f49a> (linuxPackages_5_10.rtl8812au)
- linuxPackages.rtl8814au <https://gist.github.com/23851431ebea2f5cda109de58fefdcdd> (linuxPackages_5_10.rtl8814au)
- linuxPackages.rtl8821au <https://gist.github.com/3f7b362e913c7ba1216120caecea9057> (linuxPackages_5_10.rtl8821au)
- linuxPackages.rtl8821ce <https://gist.github.com/e5dda89412b9e04dbc227173c071d43b> (linuxPackages_5_10.rtl8821ce)
- linuxPackages.rtl8821cu <https://gist.github.com/dfdd666b972049133c30065e539b8c3b> (linuxPackages_5_10.rtl8821cu)
- linuxPackages.rtl88xxau-aircrack <https://gist.github.com/bafe7a52b440d58490a06248f9777ada> (linuxPackages_5_10.rtl88xxau-aircrack)
- linuxPackages.rtw88 <https://gist.github.com/2a330616d712764b980c21865f6503b6> (linuxPackages.rtlwifi_new ,linuxPackages_5_10.rtlwifi_new ,linuxPackages_5_10.rtw88)
- linuxPackages.sch_cake <https://gist.github.com/e210c4bf189202f476c1035756c2d62a> (linuxPackages_5_10.sch_cake)
- linuxPackages.sysdig <https://gist.github.com/5a6430c01fe7ccefd8eebfcf1761f627> (linuxPackages_5_10.sysdig)
- linuxPackages.system76 <https://gist.github.com/3574ca09f99830aa612f4a09ba1e36e2> (linuxPackages_5_10.system76)
- linuxPackages.system76-acpi <https://gist.github.com/cc66b309b09cf1e6eeaa7f3baa793d63> (linuxPackages_5_10.system76-acpi)
- linuxPackages.system76-io <https://gist.github.com/be1416cc19adfc5475044f4b7c508fa2> (linuxPackages_5_10.system76-io)
- linuxPackages.systemtap <https://gist.github.com/98f2edc600dd1d83eb3eb817e37a967e> (linuxPackages_5_10.systemtap)
- linuxPackages.tbs <https://gist.github.com/1b750fce14cebd3bf0010f66b1b111ce> (linuxPackages_5_10.tbs)
- linuxPackages.tp_smapi <https://gist.github.com/253c5359e28d22f88979a41afccad308> (linuxPackages_5_10.tp_smapi)
- linuxPackages.tuxedo-keyboard <https://gist.github.com/b0d21e1119b01eee9e5122a05ca16ef6> (linuxPackages_5_10.tuxedo-keyboard)
- linuxPackages.v4l2loopback <https://gist.github.com/10fbab2035b4439dc5241c413b365123> (linuxPackages_5_10.v4l2loopback)
- linuxPackages.v86d <https://gist.github.com/3fe2043d367b7fec121613b4d472718a> (linuxPackages_5_10.v86d)
- linuxPackages.veikk-linux-driver <https://gist.github.com/8234f8e8874c5b5e2eb9d05053c90460> (linuxPackages_5_10.veikk-linux-driver)
- linuxPackages.vendor-reset <https://gist.github.com/63863855f18c33135f76b61af152e7bb> (linuxPackages_5_10.vendor-reset)
- linuxPackages.vhba <https://gist.github.com/6c0b7d8d8beebfeae83ee8106fb4ef52> (linuxPackages_5_10.vhba)
- linuxPackages.virtualbox <https://gist.github.com/6019a25a44f08aee8ae3bc44d058c2d3> (linuxPackages_5_10.virtualbox)
- linuxPackages.virtualboxGuestAdditions <https://gist.github.com/3eb99abc043565c7548700e3f7a76d47> (linuxPackages_5_10.virtualboxGuestAdditions)
- linuxPackages.xpadneo <https://gist.github.com/b014174bd80138c14e33ca355cf16607> (linuxPackages_5_10.xpadneo)
- linuxPackages.zenpower <https://gist.github.com/5e39e963973ab81b36c7b383eb1e9815> (linuxPackages_5_10.zenpower)
- linuxPackages.zfs <https://gist.github.com/9c41e068542b9d69db18d1eaaa28da5b> (linuxPackages.zfsStable ,linuxPackages_5_10.zfs ,linuxPackages_5_10.zfsStable)
- linuxPackages.zfsUnstable <https://gist.github.com/5ed1473a761c06ea5150a07313f69493> (linuxPackages_5_10.zfsUnstable)

  537 packages skipped due to time constraints:

- bpftools
- cargo-flamegraph
- displaylink
- freefall
- gnome.gnome-applets
- gpio-utils
- gwe
- linux-libre (linuxPackages-libre.kernel)
- linuxPackages-libre.acpi_call
- linuxPackages-libre.akvcam
- ...

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
