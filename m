From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Formally deprecate `boot.loader.raspberryPi`
Date: Fri, 24 Nov 2023 16:33:55 +0000
Message-ID: <241534.c1825890448@nixpkgs.nixlore.dev>
In-Reply-To: <241534@nixpkgs.nixlore.dev>
References: <241534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241534#issuecomment-1825890448
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the pointers to `sdImage.populateFirmwareCommands` and `sdImage.firmwarePartitionContents`!  That looks like exactly what I want!

I looked at the conversation about device trees, but I do not think that solves my problem since I need the GPIOs driven low very quickly (before the kernel starts) after boot to work around a hardware bug.  My understanding of device trees is that they are all kernel-space and will not do anything to the low-level boot firmware (e.g. `/boot/config.txt`), is that correct?
