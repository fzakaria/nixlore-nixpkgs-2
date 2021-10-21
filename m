From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels.linux_xanmod: 5.14.12 -> 5.14.14
Date: Thu, 21 Oct 2021 01:41:45 +0000
Message-ID: <142436.c948180656@nixpkgs.nixlore.dev>
In-Reply-To: <142436@nixpkgs.nixlore.dev>
References: <142436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142436#issuecomment-948180656
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 142436` at 0530b5e1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  46 packages failed to build:

- linuxPackages_xanmod.kernel <https://gist.github.com/0ea21a5fe1726efe017d8ebfab198a82> (linuxKernel.kernels.linux_xanmod)
- linuxPackages_xanmod.acpi_call <https://gist.github.com/4f180a96ab609cab2511fcefe874d451> (linuxKernel.packages.linux_xanmod.acpi_call)
- linuxPackages_xanmod.akvcam <https://gist.github.com/7085ff4e2c2638e65a3a755bd752002c> (linuxKernel.packages.linux_xanmod.akvcam)
- linuxPackages_xanmod.anbox <https://gist.github.com/1f367cc86ff4d55de1a78a1e4232dbc0> (linuxKernel.packages.linux_xanmod.anbox)
- linuxPackages_xanmod.apfs <https://gist.github.com/cfd9e7c1d62f7db307882e79d2370f93> (linuxKernel.packages.linux_xanmod.apfs)
- linuxPackages_xanmod.batman_adv <https://gist.github.com/839a10a3eafbef0c343bfb39b8b542c4> (linuxKernel.packages.linux_xanmod.batman_adv)
- linuxPackages_xanmod.bcc <https://gist.github.com/bb164522b78cba1849bfc697606b3169> (linuxKernel.packages.linux_xanmod.bcc)
- linuxPackages_xanmod.can-isotp <https://gist.github.com/b350541b73b975fbec4c75eb0a2b9837> (linuxKernel.packages.linux_xanmod.can-isotp)
- linuxPackages_xanmod.cryptodev <https://gist.github.com/70089978b4dd5998ade5ff489126320e> (linuxKernel.packages.linux_xanmod.cryptodev)
- linuxPackages_xanmod.ddcci-driver <https://gist.github.com/d4fd2bd13e6e1348ffe269676ca1a84e> (linuxKernel.packages.linux_xanmod.ddcci-driver)
- linuxPackages_xanmod.digimend <https://gist.github.com/09ae0bd338e2ad9fdc585ade972f2343> (linuxKernel.packages.linux_xanmod.digimend)
- linuxPackages_xanmod.ena <https://gist.github.com/9543abc85f77be1bb2bb89818e876b9d> (linuxKernel.packages.linux_xanmod.ena)
- linuxPackages_xanmod.evdi <https://gist.github.com/ea16c7adf08c5dbf4ce1f5d913e2c362> (linuxKernel.packages.linux_xanmod.evdi)
- linuxPackages_xanmod.fwts-efi-runtime <https://gist.github.com/d186291c5eaa0971ad46f1db8aaf813f> (linuxKernel.packages.linux_xanmod.fwts-efi-runtime)
- linuxPackages_xanmod.gcadapter-oc-kmod <https://gist.github.com/459708b54b63f3dafd7d7b362163c852> (linuxKernel.packages.linux_xanmod.gcadapter-oc-kmod)
- linuxPackages_xanmod.hid-nintendo <https://gist.github.com/e1a4875c7ce659bb514af9917908f715> (linuxKernel.packages.linux_xanmod.hid-nintendo)
- linuxPackages_xanmod.jool <https://gist.github.com/4fb85ff0d08fdef4b6517dfc95dce782> (linuxKernel.packages.linux_xanmod.jool)
- linuxPackages_xanmod.lttng-modules <https://gist.github.com/2034aa0875d26b94a44efb015c44128c> (linuxKernel.packages.linux_xanmod.lttng-modules)
- linuxPackages_xanmod.mba6x_bl <https://gist.github.com/f22dd54dbd7017c155db010f9abd8e07> (linuxKernel.packages.linux_xanmod.mba6x_bl)
- linuxPackages_xanmod.mbp2018-bridge-drv <https://gist.github.com/92d0747dcd8325be36bdc6f7b59b34b1> (linuxKernel.packages.linux_xanmod.mbp2018-bridge-drv)
- linuxPackages_xanmod.mwprocapture <https://gist.github.com/fc456bf2bc0869b44eaaea58279a8cdd> (linuxKernel.packages.linux_xanmod.mwprocapture)
- linuxPackages_xanmod.mxu11x0 <https://gist.github.com/4e129eca62a47baddd1e7c5506a54cf5> (linuxKernel.packages.linux_xanmod.mxu11x0)
- linuxPackages_xanmod.netatop <https://gist.github.com/5a9625b7fe7a08b2cb53bae4c9ba9e28> (linuxKernel.packages.linux_xanmod.netatop)
- linuxPackages_xanmod.oci-seccomp-bpf-hook <https://gist.github.com/2723351da7a7c1a0c351baa32f546cc5> (linuxKernel.packages.linux_xanmod.oci-seccomp-bpf-hook)
- linuxPackages_xanmod.openafs <https://gist.github.com/d5b6c6ea596e0234ba22fc68dffbe2b4> (linuxKernel.packages.linux_xanmod.openafs ,linuxPackages_xanmod.openafs_1_8)
- linuxPackages_xanmod.openafs_1_9 <https://gist.github.com/b5832e5899d7a9a522eac2fa435e0d49> (linuxKernel.packages.linux_xanmod.openafs_1_9)
- linuxPackages_xanmod.openrazer <https://gist.github.com/166bbf50042957eb9eefe4b201cb95f0> (linuxKernel.packages.linux_xanmod.openrazer)
- linuxPackages_xanmod.r8125 <https://gist.github.com/989440c1cf8852ce633ae65f31369ca8> (linuxKernel.packages.linux_xanmod.r8125)
- linuxPackages_xanmod.r8168 <https://gist.github.com/8d019d81c6f28c2a06c62e37164f2d99> (linuxKernel.packages.linux_xanmod.r8168)
- linuxPackages_xanmod.rtl8192eu <https://gist.github.com/3ae8b9dfc33769b843460dcdb17706f9> (linuxKernel.packages.linux_xanmod.rtl8192eu)
- linuxPackages_xanmod.rtl8723bs <https://gist.github.com/b87206d7fd5ca73ed47ae47d56212a8f> (linuxKernel.packages.linux_xanmod.rtl8723bs)
- linuxPackages_xanmod.rtl8812au <https://gist.github.com/ad818889f1d0d3f027de19c0de39b72b> (linuxKernel.packages.linux_xanmod.rtl8812au)
- linuxPackages_xanmod.rtl8821ce <https://gist.github.com/6d3ed577304f971f72338bb827db93e1> (linuxKernel.packages.linux_xanmod.rtl8821ce)
- linuxPackages_xanmod.rtl8821cu <https://gist.github.com/71be1344623bdb449101ad8b0db8643d> (linuxKernel.packages.linux_xanmod.rtl8821cu)
- linuxPackages_xanmod.rtl88x2bu <https://gist.github.com/3becb45d62fd0ee8cd44c86a6c1947ec> (linuxKernel.packages.linux_xanmod.rtl88x2bu)
- linuxPackages_xanmod.rtw88 <https://gist.github.com/416d0189757bea1880c86b12592c439c> (linuxPackages_xanmod.rtlwifi_new)
- linuxPackages_xanmod.rtw89 <https://gist.github.com/32dfe73219a270b37d09aa94aca1bf23> (linuxKernel.packages.linux_xanmod.rtw89)
- linuxPackages_xanmod.sch_cake <https://gist.github.com/31c8087a410b83e16b75da5175303dc0> (linuxKernel.packages.linux_xanmod.sch_cake)
- linuxPackages_xanmod.systemtap <https://gist.github.com/9492674a8c6354c274e79ce7e0c814bd> (linuxKernel.packages.linux_xanmod.systemtap)
- linuxPackages_xanmod.tuxedo-keyboard <https://gist.github.com/07ff5ef205f9a780c7d91e351bfebb3c> (linuxKernel.packages.linux_xanmod.tuxedo-keyboard)
- linuxPackages_xanmod.v4l2loopback <https://gist.github.com/66b0dfcad4531392816dcfd7235a17cb> (linuxKernel.packages.linux_xanmod.v4l2loopback)
- linuxPackages_xanmod.veikk-linux-driver <https://gist.github.com/6fad3875f6646e226b45bd73d6c347ad> (linuxKernel.packages.linux_xanmod.veikk-linux-driver)
- linuxPackages_xanmod.vhba <https://gist.github.com/e585b3517a2aef8736a4ed3e6ddbe76b> (linuxKernel.packages.linux_xanmod.vhba)
- linuxPackages_xanmod.xmm7360-pci <https://gist.github.com/0b05cc2dda308bd025976d25186a26d3> (linuxKernel.packages.linux_xanmod.xmm7360-pci)
- linuxPackages_xanmod.xpadneo <https://gist.github.com/d4b009ef6bac442cde21d3df7182dcbf> (linuxKernel.packages.linux_xanmod.xpadneo)
- linuxPackages_xanmod.zfs <https://gist.github.com/3a0c652df2f9f5b3682e71ceafea52fc> (linuxKernel.packages.linux_xanmod.zfs ,linuxPackages_xanmod.zfsStable ,linuxPackages_xanmod.zfsUnstable)

  1 package skipped due to time constraints:

- linuxPackages_xanmod.dpdk-kmods (linuxKernel.packages.linux_xanmod.dpdk-kmods)

  5 packages built successfully:

- linuxPackages_xanmod.cpupower (linuxKernel.packages.linux_xanmod.cpupower)
- linuxPackages_xanmod.hyperv-daemons (linuxKernel.packages.linux_xanmod.hyperv-daemons)
- linuxPackages_xanmod.perf (linuxKernel.packages.linux_xanmod.perf)
- linuxPackages_xanmod.tmon (linuxKernel.packages.linux_xanmod.tmon)
- linuxPackages_xanmod.usbip (linuxKernel.packages.linux_xanmod.usbip)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
