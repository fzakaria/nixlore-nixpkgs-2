From: "jcleng" <jcleng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: about iso \EFI\boot\grub.cfg
Date: Fri, 02 Sep 2022 15:43:03 +0000
Message-ID: <185543.c1235650239@nixpkgs.nixlore.dev>
In-Reply-To: <185543@nixpkgs.nixlore.dev>
References: <185543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185543#issuecomment-1235650239
X-GitHub-Login: jcleng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the indent is wrong, but the curly braces are ok
> 
> grub.cfg is produced by [nixpkgs/nixos/modules/installer/cd-dvd/iso-image.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/cd-dvd/iso-image.nix#L370)
> 
> with the ISO from https://nixos.org/download.html ...
> 
> ```
> wget https://channels.nixos.org/nixos-22.05/latest-nixos-minimal-x86_64-linux.iso
> 
> mkdir mnt
> 
> sudo mount -o loop nixos-*.iso mnt
> 
> grub-script-check mnt/EFI/boot/grub.cfg && echo ok
> ok
> ```
> 
> [nixos-minimal-22.05.2818.b82ccafb541-x86_64-linux_EFI_boot_grub.cfg.txt](https://github.com/NixOS/nixpkgs/files/9479212/nixos-minimal-22.05.2818.b82ccafb541-x86_64-linux_EFI_boot_grub.cfg.txt)

If I boot in legy mode, I have no problem. If I boot in uEFI mode, then can't boot. Could this be a compatibility problem
