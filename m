From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia-X11 build fails on 22.05 with kernel 6.0
Date: Sat, 14 Jan 2023 23:12:00 +0000
Message-ID: <195654.c1382957827@nixpkgs.nixlore.dev>
In-Reply-To: <195654@nixpkgs.nixlore.dev>
References: <195654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195654#issuecomment-1382957827
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, I think you'll often get breakages when combining the nvidia drivers with linuxPackages_latest. The upstream just doesn't fix compatibility so fast.

In my two years of doing so, there has not yet been a `linuxPackages_latest` with no upstream support from the nvidia driver, although in gentoo land I experienced the equivalent once, and I can definitely see it happen again in the future. Still, at least lately this appears to happen entirely because the nixpkgs package is not updated to nvidia driver versions that do support the latest kernel.

This is unlike the zfs module, which *does* often end up without versions supported by the latest kernels. People conflate these a lot, they do seem similar, but nvidia are actually alright at keeping their driver working (well, building, and some definition of "working", unless that new open source driver ends up working *really* well this is definitely my last nvidia GPU).

There's meta discussion around this topic happening on discourse though, so I'll close this particular can of worms again ;)
