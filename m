From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_zen: 5.14.8-zen1 -> 5.14.14-zen1
Date: Thu, 21 Oct 2021 07:05:46 +0000
Message-ID: <142444.c948318505@nixpkgs.nixlore.dev>
In-Reply-To: <142444@nixpkgs.nixlore.dev>
References: <142444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142444#issuecomment-948318505
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 142444` at 915a0c0e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  46 packages failed to build:

- linuxPackages_zen.kernel <https://gist.github.com/8a0e473f94894da37b320ec534f9ca26> (linuxKernel.kernels.linux_zen)
- linuxPackages_zen.acpi_call <https://gist.github.com/35ac18a1f20fe43630e293ab3a005fb6> (linuxKernel.packages.linux_zen.acpi_call)
- linuxPackages_zen.akvcam <https://gist.github.com/213b7f2253c293b39d4db3892a02a5b9> (linuxKernel.packages.linux_zen.akvcam)
- linuxPackages_zen.anbox <https://gist.github.com/0fe1f576834fa289f9b519dde9d7e2f4> (linuxKernel.packages.linux_zen.anbox)
- linuxPackages_zen.apfs <https://gist.github.com/0a88293041e279b0c084b77a61589bba> (linuxKernel.packages.linux_zen.apfs)
- linuxPackages_zen.batman_adv <https://gist.github.com/f05a4a2706809a378d1fcc6a5412f235> (linuxKernel.packages.linux_zen.batman_adv)
- linuxPackages_zen.bcc <https://gist.github.com/28ec648789f997df601e90e66a902d38> (linuxKernel.packages.linux_zen.bcc)
- linuxPackages_zen.can-isotp <https://gist.github.com/21d48e77bd03be45af0667a8a5139723> (linuxKernel.packages.linux_zen.can-isotp)
- linuxPackages_zen.cryptodev <https://gist.github.com/034505a3be69ea33a263035b63a46e9d> (linuxKernel.packages.linux_zen.cryptodev)
- linuxPackages_zen.ddcci-driver <https://gist.github.com/b5ddd033f7ef8fa8565d16f48f3a32f3> (linuxKernel.packages.linux_zen.ddcci-driver)
- linuxPackages_zen.digimend <https://gist.github.com/a857f6fdce86fc132ababe9e97c23014> (linuxKernel.packages.linux_zen.digimend)
- linuxPackages_zen.ena <https://gist.github.com/deb5e24ea2cbe867c91f8a61546c43cd> (linuxKernel.packages.linux_zen.ena)
- linuxPackages_zen.evdi <https://gist.github.com/a7a747f0eee15de87fb2333532c9b7fc> (linuxKernel.packages.linux_zen.evdi)
- linuxPackages_zen.fwts-efi-runtime <https://gist.github.com/db4e077fed914114e22703f84222bc3d> (linuxKernel.packages.linux_zen.fwts-efi-runtime)
- linuxPackages_zen.gcadapter-oc-kmod <https://gist.github.com/1593fa3d786a90a573ee87710d2abaa1> (linuxKernel.packages.linux_zen.gcadapter-oc-kmod)
- linuxPackages_zen.hid-nintendo <https://gist.github.com/8d03be3f2c9c46c2af5f091b5dac3056> (linuxKernel.packages.linux_zen.hid-nintendo)
- linuxPackages_zen.jool <https://gist.github.com/3277b0099a5641b15d67036c7e8a0da0> (linuxKernel.packages.linux_zen.jool)
- linuxPackages_zen.lttng-modules <https://gist.github.com/8cc61c58130ecf755cbcc5e073786373> (linuxKernel.packages.linux_zen.lttng-modules)
- linuxPackages_zen.mba6x_bl <https://gist.github.com/666ccda55704a222f56f8a3902a7cb4f> (linuxKernel.packages.linux_zen.mba6x_bl)
- linuxPackages_zen.mbp2018-bridge-drv <https://gist.github.com/0d2a88c0e06d09400fcc608cf50e145b> (linuxKernel.packages.linux_zen.mbp2018-bridge-drv)
- linuxPackages_zen.mwprocapture <https://gist.github.com/722303d86347c5b0e82040859a5ea7b5> (linuxKernel.packages.linux_zen.mwprocapture)
- linuxPackages_zen.mxu11x0 <https://gist.github.com/09e038ea71b93f7f46956455c09dc6fa> (linuxKernel.packages.linux_zen.mxu11x0)
- linuxPackages_zen.netatop <https://gist.github.com/a8b2d00b12fec29e14d6bf35b98cf373> (linuxKernel.packages.linux_zen.netatop)
- linuxPackages_zen.oci-seccomp-bpf-hook <https://gist.github.com/5ccbd345efd7c93f631b073f936dd679> (linuxKernel.packages.linux_zen.oci-seccomp-bpf-hook)
- linuxPackages_zen.openafs <https://gist.github.com/35781b2c7fded99d64b1fb07630a3241> (linuxKernel.packages.linux_zen.openafs ,linuxPackages_zen.openafs_1_8)
- linuxPackages_zen.openafs_1_9 <https://gist.github.com/41daec7d5611504004983ad81f15ac48> (linuxKernel.packages.linux_zen.openafs_1_9)
- linuxPackages_zen.openrazer <https://gist.github.com/331f4653ecfde895d81b32f367dc89a7> (linuxKernel.packages.linux_zen.openrazer)
- linuxPackages_zen.r8125 <https://gist.github.com/1a63ee6eac8634b4844864916e0196a3> (linuxKernel.packages.linux_zen.r8125)
- linuxPackages_zen.r8168 <https://gist.github.com/c81b8b403d14f893a26b76211c6ee148> (linuxKernel.packages.linux_zen.r8168)
- linuxPackages_zen.rtl8192eu <https://gist.github.com/22dcd115e1d9210152fcf4e360463ae9> (linuxKernel.packages.linux_zen.rtl8192eu)
- linuxPackages_zen.rtl8723bs <https://gist.github.com/38026dca46279f145c879df575b896f7> (linuxKernel.packages.linux_zen.rtl8723bs)
- linuxPackages_zen.rtl8812au <https://gist.github.com/0f1c4958613bc329052c4e22a2e0eadf> (linuxKernel.packages.linux_zen.rtl8812au)
- linuxPackages_zen.rtl8821ce <https://gist.github.com/3dfdce1f073b099f4dec86b126a5ac1a> (linuxKernel.packages.linux_zen.rtl8821ce)
- linuxPackages_zen.rtl8821cu <https://gist.github.com/6632ccde4a19745d1e703025789078a8> (linuxKernel.packages.linux_zen.rtl8821cu)
- linuxPackages_zen.rtl88x2bu <https://gist.github.com/adec1b7eeb38bd85ebc0e6322fe0a148> (linuxKernel.packages.linux_zen.rtl88x2bu)
- linuxPackages_zen.rtw88 <https://gist.github.com/f5a985a9e0489c5e00dfdd685482d9cb> (linuxPackages_zen.rtlwifi_new)
- linuxPackages_zen.rtw89 <https://gist.github.com/ec1aaa36540566afff83b09b459b81fc> (linuxKernel.packages.linux_zen.rtw89)
- linuxPackages_zen.sch_cake <https://gist.github.com/fb832d9912ada726d2d72eaad1ec2e52> (linuxKernel.packages.linux_zen.sch_cake)
- linuxPackages_zen.systemtap <https://gist.github.com/e1d9120cea90f2fc493fdf4926f6b8c3> (linuxKernel.packages.linux_zen.systemtap)
- linuxPackages_zen.tuxedo-keyboard <https://gist.github.com/4264cc8710a446ad9c678cce4cd5ea1f> (linuxKernel.packages.linux_zen.tuxedo-keyboard)
- linuxPackages_zen.v4l2loopback <https://gist.github.com/6bbe120689221de41239e524fb34199a> (linuxKernel.packages.linux_zen.v4l2loopback)
- linuxPackages_zen.veikk-linux-driver <https://gist.github.com/8738b9acb340a59ed9b4c424d97f4f5c> (linuxKernel.packages.linux_zen.veikk-linux-driver)
- linuxPackages_zen.vhba <https://gist.github.com/2085df875728fbc7bec7648d9798c505> (linuxKernel.packages.linux_zen.vhba)
- linuxPackages_zen.xmm7360-pci <https://gist.github.com/afd43baa6eb7447037b4c96e460e8bb2> (linuxKernel.packages.linux_zen.xmm7360-pci)
- linuxPackages_zen.xpadneo <https://gist.github.com/69b5e09d311a1f461f78a72b3a2cde08> (linuxKernel.packages.linux_zen.xpadneo)
- linuxPackages_zen.zfs <https://gist.github.com/70095ad12ade18ee69bc8e860bfeeee3> (linuxKernel.packages.linux_zen.zfs ,linuxPackages_zen.zfsStable ,linuxPackages_zen.zfsUnstable)

  1 package skipped due to time constraints:

- linuxPackages_zen.dpdk-kmods (linuxKernel.packages.linux_zen.dpdk-kmods)

  5 packages built successfully:

- linuxPackages_zen.cpupower (linuxKernel.packages.linux_zen.cpupower)
- linuxPackages_zen.hyperv-daemons (linuxKernel.packages.linux_zen.hyperv-daemons)
- linuxPackages_zen.perf (linuxKernel.packages.linux_zen.perf)
- linuxPackages_zen.tmon (linuxKernel.packages.linux_zen.tmon)
- linuxPackages_zen.usbip (linuxKernel.packages.linux_zen.usbip)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
