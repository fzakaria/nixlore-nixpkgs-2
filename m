From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels.linux_xanmod: 5.14.6 -> 5.14.7
Date: Thu, 23 Sep 2021 03:13:18 +0000
Message-ID: <139066.c925476494@nixpkgs.nixlore.dev>
In-Reply-To: <139066@nixpkgs.nixlore.dev>
References: <139066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139066#issuecomment-925476494
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139066` at 0785430a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  47 packages failed to build:

- linuxPackages_xanmod.kernel <https://gist.github.com/bea737898d8a9f0ed2966d9bf8b655d3> (linuxKernel.kernels.linux_xanmod)
- linuxPackages_xanmod.acpi_call <https://gist.github.com/d1ceaf91800e09eb93077ae55849c7b4> (linuxKernel.packages.linux_xanmod.acpi_call)
- linuxPackages_xanmod.akvcam <https://gist.github.com/0576dd1ba132337a50fc50daa5965cbb> (linuxKernel.packages.linux_xanmod.akvcam)
- linuxPackages_xanmod.anbox <https://gist.github.com/4d37ca6d8ac9adfe4299a57879d46090> (linuxKernel.packages.linux_xanmod.anbox)
- linuxPackages_xanmod.apfs <https://gist.github.com/49576f1032e38934de6be98afdde1ef2> (linuxKernel.packages.linux_xanmod.apfs)
- linuxPackages_xanmod.batman_adv <https://gist.github.com/13b1d42d3525b5524addef610c1f087f> (linuxKernel.packages.linux_xanmod.batman_adv)
- linuxPackages_xanmod.bcc <https://gist.github.com/9afa26bcf2a5ab2ebb5a3ea08139634a> (linuxKernel.packages.linux_xanmod.bcc)
- linuxPackages_xanmod.can-isotp <https://gist.github.com/b4df109989abb9c49a3dd7d4f4f02755> (linuxKernel.packages.linux_xanmod.can-isotp)
- linuxPackages_xanmod.cryptodev <https://gist.github.com/29b9be3c1559466b27cb3fc50be6dedd> (linuxKernel.packages.linux_xanmod.cryptodev)
- linuxPackages_xanmod.ddcci-driver <https://gist.github.com/fe0eadf0d453a4998e576b694d872de7> (linuxKernel.packages.linux_xanmod.ddcci-driver)
- linuxPackages_xanmod.digimend <https://gist.github.com/2884bd8e1b788777ae3d033a13cb0597> (linuxKernel.packages.linux_xanmod.digimend)
- linuxPackages_xanmod.ena <https://gist.github.com/a4040de95b2483fc8754aaf3c4e4220b> (linuxKernel.packages.linux_xanmod.ena)
- linuxPackages_xanmod.evdi <https://gist.github.com/e8b7da53a61719dff7792d99b2856bb4> (linuxKernel.packages.linux_xanmod.evdi)
- linuxPackages_xanmod.fwts-efi-runtime <https://gist.github.com/1665ec4aadb008e60d3962ae5da96ed9> (linuxKernel.packages.linux_xanmod.fwts-efi-runtime)
- linuxPackages_xanmod.gcadapter-oc-kmod <https://gist.github.com/8b241d039bc34d6e2667fb9c86834b6d> (linuxKernel.packages.linux_xanmod.gcadapter-oc-kmod)
- linuxPackages_xanmod.hid-nintendo <https://gist.github.com/b16ec1b4f32f463c04b641ccbe4b7a57> (linuxKernel.packages.linux_xanmod.hid-nintendo)
- linuxPackages_xanmod.jool <https://gist.github.com/f9760af738893f153d29d488a57ae2af> (linuxKernel.packages.linux_xanmod.jool)
- linuxPackages_xanmod.lttng-modules <https://gist.github.com/ad5b2e3d8b5c20c8dba26821108a4e10> (linuxKernel.packages.linux_xanmod.lttng-modules)
- linuxPackages_xanmod.mba6x_bl <https://gist.github.com/acc5a935ddf2673c0091d499c0b65979> (linuxKernel.packages.linux_xanmod.mba6x_bl)
- linuxPackages_xanmod.mbp2018-bridge-drv <https://gist.github.com/8a3ca852b183a2fa67881f91257362c8> (linuxKernel.packages.linux_xanmod.mbp2018-bridge-drv)
- linuxPackages_xanmod.mwprocapture <https://gist.github.com/29495124490c8e9a78d914d4f7e28cce> (linuxKernel.packages.linux_xanmod.mwprocapture)
- linuxPackages_xanmod.mxu11x0 <https://gist.github.com/b1cb9948cc31e46f3055bebc38ec082a> (linuxKernel.packages.linux_xanmod.mxu11x0)
- linuxPackages_xanmod.netatop <https://gist.github.com/920d3be2b988817b3555705ab26368d5> (linuxKernel.packages.linux_xanmod.netatop)
- linuxPackages_xanmod.oci-seccomp-bpf-hook <https://gist.github.com/dc455ecf56e4e75d460bcb5d04b0476e> (linuxKernel.packages.linux_xanmod.oci-seccomp-bpf-hook)
- linuxPackages_xanmod.openafs <https://gist.github.com/3da8f591deb5cad76ea4505b45e9631f> (linuxKernel.packages.linux_xanmod.openafs ,linuxPackages_xanmod.openafs_1_8)
- linuxPackages_xanmod.openafs_1_9 <https://gist.github.com/216f343a387366a1ddf825c05b73a9b0> (linuxKernel.packages.linux_xanmod.openafs_1_9)
- linuxPackages_xanmod.openrazer <https://gist.github.com/3be0c974c6029d4cae699c40a075f7ba> (linuxKernel.packages.linux_xanmod.openrazer)
- linuxPackages_xanmod.perf <https://gist.github.com/ac8d8ba3e6643befeb6ee32e8cdfd4bd> (linuxKernel.packages.linux_xanmod.perf)
- linuxPackages_xanmod.r8125 <https://gist.github.com/9b1cf134fbb065c6c094e9afcca54ce9> (linuxKernel.packages.linux_xanmod.r8125)
- linuxPackages_xanmod.r8168 <https://gist.github.com/52d034177daec9f441f265d212b5d386> (linuxKernel.packages.linux_xanmod.r8168)
- linuxPackages_xanmod.rtl8192eu <https://gist.github.com/a5da9bfa45c8c4b8d6dcd9a6652dbcd7> (linuxKernel.packages.linux_xanmod.rtl8192eu)
- linuxPackages_xanmod.rtl8723bs <https://gist.github.com/61a033b7551f5e0e1743f84f5a0ff10c> (linuxKernel.packages.linux_xanmod.rtl8723bs)
- linuxPackages_xanmod.rtl8812au <https://gist.github.com/38b4f4f4c65a2a314fc24975a9da0efc> (linuxKernel.packages.linux_xanmod.rtl8812au)
- linuxPackages_xanmod.rtl8821ce <https://gist.github.com/d14f8b4bae69445f53dd506a248ab7d9> (linuxKernel.packages.linux_xanmod.rtl8821ce)
- linuxPackages_xanmod.rtl8821cu <https://gist.github.com/5b420512d846a29eb7335b9cd371688a> (linuxKernel.packages.linux_xanmod.rtl8821cu)
- linuxPackages_xanmod.rtl88x2bu <https://gist.github.com/b1fc31e28cb7e7f4113ed92e3db600f0> (linuxKernel.packages.linux_xanmod.rtl88x2bu)
- linuxPackages_xanmod.rtw88 <https://gist.github.com/dbbd740e3e240a5bda3da28eb3017a53> (linuxPackages_xanmod.rtlwifi_new)
- linuxPackages_xanmod.rtw89 <https://gist.github.com/9c8951f01a94b66e2c1264ad515fd0f3> (linuxKernel.packages.linux_xanmod.rtw89)
- linuxPackages_xanmod.sch_cake <https://gist.github.com/8ab7180ac025d20476658712489977a8> (linuxKernel.packages.linux_xanmod.sch_cake)
- linuxPackages_xanmod.systemtap <https://gist.github.com/cb3bfc8bf08091653c39d7c8bdacc262> (linuxKernel.packages.linux_xanmod.systemtap)
- linuxPackages_xanmod.tuxedo-keyboard <https://gist.github.com/abee35ab7a597725aa291cb6f37dcd3e> (linuxKernel.packages.linux_xanmod.tuxedo-keyboard)
- linuxPackages_xanmod.v4l2loopback <https://gist.github.com/4b6134864e8acc56e11b077a8141d617> (linuxKernel.packages.linux_xanmod.v4l2loopback)
- linuxPackages_xanmod.veikk-linux-driver <https://gist.github.com/d3dc4e8ec1309b244c588505c45db155> (linuxKernel.packages.linux_xanmod.veikk-linux-driver)
- linuxPackages_xanmod.vhba <https://gist.github.com/fca828bb8491f25303d2bcfa050e5c54> (linuxKernel.packages.linux_xanmod.vhba)
- linuxPackages_xanmod.xmm7360-pci <https://gist.github.com/cb7e09e7c4304dc29f33a0a8d61df8c9> (linuxKernel.packages.linux_xanmod.xmm7360-pci)
- linuxPackages_xanmod.xpadneo <https://gist.github.com/1dbe17ecd71522fc5ec0deae3e94ede4> (linuxKernel.packages.linux_xanmod.xpadneo)
- linuxPackages_xanmod.zfs <https://gist.github.com/8baf63f4ef191178ae4fd7e97c1798b2> (linuxKernel.packages.linux_xanmod.zfs ,linuxPackages_xanmod.zfsStable ,linuxPackages_xanmod.zfsUnstable)

  1 package skipped due to time constraints:

- linuxPackages_xanmod.dpdk-kmods (linuxKernel.packages.linux_xanmod.dpdk-kmods)

  4 packages built successfully:

- linuxPackages_xanmod.cpupower (linuxKernel.packages.linux_xanmod.cpupower)
- linuxPackages_xanmod.hyperv-daemons (linuxKernel.packages.linux_xanmod.hyperv-daemons)
- linuxPackages_xanmod.tmon (linuxKernel.packages.linux_xanmod.tmon)
- linuxPackages_xanmod.usbip (linuxKernel.packages.linux_xanmod.usbip)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
