From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apfs: unstable-2021-06-25 -> unstable-2021-09-21
Date: Mon, 27 Sep 2021 09:16:56 +0000
Message-ID: <139461.c927682416@nixpkgs.nixlore.dev>
In-Reply-To: <139461@nixpkgs.nixlore.dev>
References: <139461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139461#issuecomment-927682416
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know why it shows linuxKernel.packages.linux_4_4.apfs as "failed to build" since it is explicitly marked as broken.
This is what nixpkgs-review prints on my machine:

3 packages marked as broken and skipped:
linuxKernel.packages.linux_4_4.apfs linuxKernel.packages.linux_latest_libre.apfs linuxKernel.packages.linux_libre.apfs

5 packages failed to build:
linuxKernel.packages.linux_4_14_hardened.apfs linuxKernel.packages.linux_4_19_hardened.apfs linuxKernel.packages.linux_hardened.apfs linuxKernel.packages.linux_5_14_hardened.apfs linuxKernel.packages.linux_5_4_hardened.apfs

12 packages built:
linuxKernel.packages.linux_4_14.apfs linuxKernel.packages.linux_4_19.apfs linuxKernel.packages.linux_4_9.apfs linuxKernel.packages.linux_5_10.apfs linuxKernel.packages.linux_5_13.apfs linuxKernel.packages.linux_5_13_hardened.apfs linuxKernel.packages.linux_5_14.apfs linuxKernel.packages.linux_5_4.apfs linuxKernel.packages.linux_lqx.apfs linuxKernel.packages.linux_testing_bcachefs.apfs linuxKernel.packages.linux_xanmod.apfs linuxKernel.packages.linux_zen.apfs
