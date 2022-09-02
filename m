From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: about iso \EFI\boot\grub.cfg
Date: Fri, 02 Sep 2022 15:34:02 +0000
Message-ID: <185543.c1235640704@nixpkgs.nixlore.dev>
In-Reply-To: <185543@nixpkgs.nixlore.dev>
References: <185543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185543#issuecomment-1235640704
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the indent is wrong, but the curly braces are ok

grub.cfg is produced by [nixpkgs/nixos/modules/installer/cd-dvd/iso-image.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/cd-dvd/iso-image.nix#L370)

with the ISO from https://nixos.org/download.html ...

```
wget https://channels.nixos.org/nixos-22.05/latest-nixos-minimal-x86_64-linux.iso

mkdir mnt

sudo mount -o loop nixos-*.iso mnt

grub-script-check mnt/EFI/boot/grub.cfg && echo ok
ok
```

[nixos-minimal-22.05.2818.b82ccafb541-x86_64-linux_EFI_boot_grub.cfg.txt](https://github.com/NixOS/nixpkgs/files/9479212/nixos-minimal-22.05.2818.b82ccafb541-x86_64-linux_EFI_boot_grub.cfg.txt)
