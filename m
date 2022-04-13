From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos logo stretched on isolinux splash screen
Date: Wed, 13 Apr 2022 14:44:39 +0000
Message-ID: <168434.c1098140723@nixpkgs.nixlore.dev>
In-Reply-To: <168434@nixpkgs.nixlore.dev>
References: <168434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168434#issuecomment-1098140723
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. I think this is isolinux, not GRUB. [ISOs currently use GRUB for EFI.](https://github.com/NixOS/nixpkgs/blob/bcafc1e5fea642f860de877ff2b5e316039484e3/nixos/modules/installer/cd-dvd/iso-image.nix#L751)
2. Is this the standard ISO or a custom one?
3. What graphic card and what resolution? This has a lot of influence on bootloader graphics.
