From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8192eu: 4.4.1.20210403 -> 4.4.1.20211023
Date: Sat, 06 Nov 2021 18:59:36 +0000
Message-ID: <144859.r799468603@nixpkgs.nixlore.dev>
In-Reply-To: <144859@nixpkgs.nixlore.dev>
References: <144859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144859#pullrequestreview-799468603
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/144859

1 package marked as broken and skipped:
linuxKernel.packages.linux_testing_bcachefs.rtl8192eu

1 package failed to build:
linuxKernel.packages.linux_hardened.rtl8192eu

17 packages built:
linuxKernel.packages.linux_4_14.rtl8192eu linuxKernel.packages.linux_4_14_hardened.rtl8192eu linuxKernel.packages.linux_4_19.rtl8192eu linuxKernel.packages.linux_4_19_hardened.rtl8192eu linuxKernel.packages.linux_4_4.rtl8192eu linuxKernel.packages.linux_4_9.rtl8192eu linuxKernel.packages.linux_5_10.rtl8192eu linuxKernel.packages.linux_5_14.rtl8192eu linuxKernel.packages.linux_5_14_hardened.rtl8192eu linuxKernel.packages.linux_5_15.rtl8192eu linuxKernel.packages.linux_5_4.rtl8192eu linuxKernel.packages.linux_5_4_hardened.rtl8192eu linuxKernel.packages.linux_latest_libre.rtl8192eu linuxKernel.packages.linux_libre.rtl8192eu linuxKernel.packages.linux_lqx.rtl8192eu linuxKernel.packages.linux_xanmod.rtl8192eu linuxKernel.packages.linux_zen.rtl8192eu
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
