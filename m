From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4: Can't mount SD card during boot [new model]
Date: Tue, 28 Sep 2021 18:52:17 +0000
Message-ID: <135828.c929532861@nixpkgs.nixlore.dev>
In-Reply-To: <135828@nixpkgs.nixlore.dev>
References: <135828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135828#issuecomment-929532861
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When *actually* following the generic distro configuration concept, other distros *too* will have their FDT replaced by a dtb file from the distro. I'm pretty sure Fedora would have the same issue with their UEFI+U-Boot scheme.

> other distros just drop their own DTBs into the firmware partition

I wouldn't compare non-U-Boot raspberry pi setups, since yes, that would be about right. But U-Boot contributors wouldn't really care about that setup :).

> I'll have to ask around IRC tomorrow

You can ping me if you want to (samueldr on their IRC channel). If you need to chat I'm on the NixOS matrix spaces, [#nixos-on-arm:nixos.org](https://matrix.to/#/#nixos-on-arm:nixos.org) is a good place for that.
