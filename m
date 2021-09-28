From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4: Can't mount SD card during boot [new model]
Date: Tue, 28 Sep 2021 18:27:56 +0000
Message-ID: <135828.c929515637@nixpkgs.nixlore.dev>
In-Reply-To: <135828@nixpkgs.nixlore.dev>
References: <135828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135828#issuecomment-929515637
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The good contributors at U-Boot were, in my experience a year or two back, really receptive at good questions about contribution on their IRC channel. I expect it would still be the same.

Maybe drop in asking for thoughts on the implementation.

As for contributing to U-Boot, it's a linux-like contribution workflow. Though luckily enough there's just one mailing list to consider, not a fractal of them. The change could be sent outright as the initial revision of the change, I've seen worse as initial revisions of changes. Another option is to `[RFC]` the patch, which is not an RFC like in Rust or NixOS, I believe RFCs there stands strictly for "request for comment".

If it was for myself, I would ask on IRC for comments, then send the initial revision without an RFC. It's self-contained to a specific family of devices.

I'll try the change. At a glance, wouldn't this run on "non 4 family" Raspberry Pi devices too? Though with a shallow reading it looks fine, and more importantly, well documented. (Though I wouldn't name drop a distribution in the comment, and rather refer to the [Generic Distro Configuration Concept](https://source.denx.de/u-boot/u-boot/-/blob/master/doc/README.distro).)
