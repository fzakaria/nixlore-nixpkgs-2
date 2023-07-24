From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regression: installer ISO is no longer bootable using ventoy after grub update
Date: Mon, 24 Jul 2023 06:07:07 +0000
Message-ID: <245101.c1647271228@nixpkgs.nixlore.dev>
In-Reply-To: <245101@nixpkgs.nixlore.dev>
References: <245101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245101#issuecomment-1647271228
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm able to reproduce it using qemu/ovmf. Be sure to boot it using Ventoy.

Enabling OVMF debug logging (qemu: `-debugcon file:debug.log -global isa-debugcon.iobase=0x402`) shows no obvious errors and suggests `BOOTX64.EFI` is loaded.
