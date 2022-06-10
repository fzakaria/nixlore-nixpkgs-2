From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] *: riscv fixes/changes
Date: Fri, 10 Jun 2022 03:10:12 +0000
Message-ID: <168826.c1151879731@nixpkgs.nixlore.dev>
In-Reply-To: <168826@nixpkgs.nixlore.dev>
References: <168826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168826#issuecomment-1151879731
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The correct documentation is the one from upstream U-Boot, which the toradex page linked to (but it moved since).

 - https://source.denx.de/u-boot/u-boot/-/blob/v2022.04/doc/develop/distro.rst

I'll also note that the toradex page is either outdated, or they didn't include the fact that the generic distro boot will boot UEFI. UEFI would be considered the preferred way forward, unless a requirement isn't met by UEFI and extlinux-compatible provides it.

See also [planning for a better NixOS on ARM](https://discourse.nixos.org/t/planning-for-a-better-nixos-on-arm/15346), pretty much everything applies to RISC V too.
