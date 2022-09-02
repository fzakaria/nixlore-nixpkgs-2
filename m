From: "jcleng" <jcleng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: about iso \EFI\boot\grub.cfg
Date: Fri, 02 Sep 2022 16:13:45 +0000
Message-ID: <185543.c1235681704@nixpkgs.nixlore.dev>
In-Reply-To: <185543@nixpkgs.nixlore.dev>
References: <185543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185543#issuecomment-1235681704
X-GitHub-Login: jcleng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cannot reproduce in qemu + [uefi bios](https://www.ubuntubuzz.com/2021/04/how-to-boot-uefi-on-qemu.html)
> 
> ```
> wget https://channels.nixos.org/nixos-22.05/latest-nixos-minimal-x86_64-linux.iso
> 
> nix-shell -p qemu OVMF.fd
> this path will be fetched (0.91 MiB download, 8.00 MiB unpacked):
>   /nix/store/ksch3xpsb8cs5x143zml99gafd8fnl26-OVMF-202202-fd
> copying path '/nix/store/ksch3xpsb8cs5x143zml99gafd8fnl26-OVMF-202202-fd' from 'https://cache.nixos.org'...
> 
> qemu-system-x86_64 -bios /nix/store/ksch3xpsb8cs5x143zml99gafd8fnl26-OVMF-202202-fd/FV/OVMF.fd -cdrom nixos-*.iso -m 512
> ```
> 
> > If I boot in uEFI mode, then can't boot.
> 
> whats your error?
> 
> > It needs to be manually modified every time.
> 
> how do you fix `grub.cfg`?

but the latest version seems to fail, and only Legey mode works on the Livecd
