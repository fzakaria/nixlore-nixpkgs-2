From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/modules/installer/sd-card/sd-image-mips64el.nix: init
Date: Mon, 15 May 2023 06:23:03 +0000
Message-ID: <194153.c1547255476@nixpkgs.nixlore.dev>
In-Reply-To: <194153@nixpkgs.nixlore.dev>
References: <194153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194153#issuecomment-1547255476
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mips64 uboot appears to be under some kind of evil initrd-hating curse; all the examples I can find either don't use an initrd (like my systems) or else compile it into the kernel using `CONFIG_INITRAMFS_SOURCE`, which nixpkgs appears to not support.

I'll deal with this later.
