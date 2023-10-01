From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: 2.1.12 -> 2.1.13
Date: Sun, 01 Oct 2023 23:02:11 +0000
Message-ID: <257755.c1742230837@nixpkgs.nixlore.dev>
In-Reply-To: <257755@nixpkgs.nixlore.dev>
References: <257755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257755#issuecomment-1742230837
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that using the ZFS kernel module from `master` works on `linuxPackages_xanmod_stable`. However, I'm finding you have to compile the whole Xanmod kernel, manually.

I may switch to stock Linux whilst I wait for this bump to either hit unstable or 23.05. It wasn't working in 23.05 or unstable (Xanmod and ZFS) last time I tried, which was this evening.

Have to admit, I don't really like using Git/unstable for kernels, but with the lack of a similar construct like [this](https://nixos.wiki/wiki/ZFS#latestCompatibleLinuxPackages_of_ZFS_for_boot.kernelPackages) for Xanmod, I think I'll have to stick with it. Maybe lock Nixpkgs in my Flake.
