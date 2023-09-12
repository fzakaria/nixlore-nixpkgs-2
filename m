From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxManualConfig: generalize `depmod` resolution
Date: Tue, 12 Sep 2023 19:15:10 +0000
Message-ID: <254723.c1716280866@nixpkgs.nixlore.dev>
In-Reply-To: <254723@nixpkgs.nixlore.dev>
References: <254723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254723#issuecomment-1716280866
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally checked for `modules.dep` in the derivation results:

```console
❯ find -L . -name 'modules.dep'
./linux/lib/modules/6.1.52/modules.dep
./linux-libre/lib/modules/6.1.52-gnu/modules.dep
./linux-rt/lib/modules/5.4.254-rt85/modules.dep
./linux-rt_latest/lib/modules/6.1.46-rt13/modules.dep
./linuxKernel.kernels.linux_4_14/lib/modules/4.14.325/modules.dep
./linuxKernel.kernels.linux_4_14_hardened/lib/modules/4.14.325-hardened1/modules.dep
./linuxKernel.kernels.linux_4_19/lib/modules/4.19.294/modules.dep
./linuxKernel.kernels.linux_4_19_hardened/lib/modules/4.19.294-hardened1/modules.dep
./linuxKernel.kernels.linux_5_10/lib/modules/5.10.194/modules.dep
./linuxKernel.kernels.linux_5_10_hardened/lib/modules/5.10.194-hardened1/modules.dep
./linuxKernel.kernels.linux_5_15/lib/modules/5.15.131/modules.dep
./linuxKernel.kernels.linux_5_15_hardened/lib/modules/5.15.130-hardened1/modules.dep
./linuxKernel.kernels.linux_5_4/lib/modules/5.4.256/modules.dep
./linuxKernel.kernels.linux_5_4_hardened/lib/modules/5.4.256-hardened1/modules.dep
./linuxKernel.kernels.linux_hardened/lib/modules/6.1.51-hardened1/modules.dep
./linuxKernel.kernels.linux_6_4/lib/modules/6.4.15/modules.dep
./linuxKernel.kernels.linux_6_4_hardened/lib/modules/6.4.14-hardened1/modules.dep
./linuxKernel.kernels.linux_6_5/lib/modules/6.5.2/modules.dep
./linuxKernel.kernels.linux_latest_libre/lib/modules/6.5.2-gnu/modules.dep
./linuxKernel.kernels.linux_lqx/lib/modules/6.4.14-lqx1/modules.dep
./linuxKernel.kernels.linux_rt_5_10/lib/modules/5.10.186-rt91/modules.dep
./linuxKernel.kernels.linux_rt_5_15/lib/modules/5.15.129-rt67/modules.dep
./linuxKernel.kernels.linux_testing/lib/modules/6.6.0-rc1/modules.dep
./linuxKernel.kernels.linux_testing_bcachefs/lib/modules/6.4.15/modules.dep
./linuxKernel.kernels.linux_xanmod/lib/modules/6.1.47-xanmod1/modules.dep
./linuxKernel.kernels.linux_xanmod_latest/lib/modules/6.4.12-xanmod1/modules.dep
./linuxKernel.kernels.linux_zen/lib/modules/6.5.2-zen1/modules.dep
./linuxKernel.packages.linux_4_14.ixgbevf/lib/modules/4.14.325/modules.dep
./linuxKernel.packages.linux_4_14_hardened.ixgbevf/lib/modules/4.14.325-hardened1/modules.dep
./linuxKernel.packages.linux_4_19.ixgbevf/lib/modules/4.19.294/modules.dep
./linuxKernel.packages.linux_4_19_hardened.ixgbevf/lib/modules/4.19.294-hardened1/modules.dep
```
