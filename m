From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: Booting form LVM/LUKS fails with "failed to alloc_cipher" and "crypt: unknown target type" after upgrade
Date: Thu, 08 Jul 2021 08:32:52 +0000
Message-ID: <124902.c876244988@nixpkgs.nixlore.dev>
In-Reply-To: <124902@nixpkgs.nixlore.dev>
References: <124902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124902#issuecomment-876244988
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am pretty sure I am running an unmodified Kernel and I am definitely using LUKS2 for `/` (not for the boot-partition, so GRUB is not relevant here). Also, the screenshot of the original issue report shows a failure in stage 1.



Here:
```
$ sudo cryptsetup luksDump /dev/sdb2
LUKS header information
Version:       	2

$ ls /boot/kernels
65f9va1ql6x2vy23x4nqw0x18jz3a3x8-linux-5.10.45-bzImage
```
