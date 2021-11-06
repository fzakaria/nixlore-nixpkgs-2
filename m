From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl88x2bu: 2021-05-18 -> 2021-11-04
Date: Sat, 06 Nov 2021 19:01:20 +0000
Message-ID: <144861.r799468735@nixpkgs.nixlore.dev>
In-Reply-To: <144861@nixpkgs.nixlore.dev>
References: <144861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144861#pullrequestreview-799468735
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/144861

1 package marked as broken and skipped:
linuxKernel.packages.linux_testing_bcachefs.rtl88x2bu

1 package failed to build:
linuxKernel.packages.linux_hardened.rtl88x2bu

17 packages built:
linuxKernel.packages.linux_4_14.rtl88x2bu linuxKernel.packages.linux_4_14_hardened.rtl88x2bu linuxKernel.packages.linux_4_19.rtl88x2bu linuxKernel.packages.linux_4_19_hardened.rtl88x2bu linuxKernel.packages.linux_4_4.rtl88x2bu linuxKernel.packages.linux_4_9.rtl88x2bu linuxKernel.packages.linux_5_10.rtl88x2bu linuxKernel.packages.linux_5_14.rtl88x2bu linuxKernel.packages.linux_5_14_hardened.rtl88x2bu linuxKernel.packages.linux_5_15.rtl88x2bu linuxKernel.packages.linux_5_4.rtl88x2bu linuxKernel.packages.linux_5_4_hardened.rtl88x2bu linuxKernel.packages.linux_latest_libre.rtl88x2bu linuxKernel.packages.linux_libre.rtl88x2bu linuxKernel.packages.linux_lqx.rtl88x2bu linuxKernel.packages.linux_xanmod.rtl88x2bu linuxKernel.packages.linux_zen.rtl88x2bu
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
