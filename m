From: "faulesocke" <faulesocke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GRUB: Unable to decrypt luks2 partitions
Date: Mon, 10 May 2021 19:56:38 +0000
Message-ID: <122449.c837240094@nixpkgs.nixlore.dev>
In-Reply-To: <122449@nixpkgs.nixlore.dev>
References: <122449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122449#issuecomment-837240094
X-GitHub-Login: faulesocke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am 99% sure my setup should work with an upstream grub2. I know that at least some Arch Linux guys got it working (https://aur.archlinux.org/packages/grub-git/).

It is probably not a missing build option, since on nixos the file `/boot/grub/i386-pc/luks2.mod` exists. So it must have something to do with "installing" grub.
