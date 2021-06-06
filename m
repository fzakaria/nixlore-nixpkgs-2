From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: Booting form LVM/LUKS fails with "failed to alloc_cipher" and "crypt: unknown target type" after upgrade
Date: Sun, 06 Jun 2021 06:23:07 +0000
Message-ID: <124902.c855346585@nixpkgs.nixlore.dev>
In-Reply-To: <124902@nixpkgs.nixlore.dev>
References: <124902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124902#issuecomment-855346585
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `linuxPackages_5_4` indeed fixes the issue. I also tried including `dm-crypt` into modules loaded by initrd but that didn't work.

Is there anyone who should be CC'd to this? I can't find a maintainer section for the kernel modules or packages.
