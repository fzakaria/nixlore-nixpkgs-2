From: "goertzenator" <goertzenator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regression: installer ISO is no longer bootable using ventoy after grub update
Date: Tue, 12 Sep 2023 19:22:41 +0000
Message-ID: <245101.c1716291259@nixpkgs.nixlore.dev>
In-Reply-To: <245101@nixpkgs.nixlore.dev>
References: <245101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245101#issuecomment-1716291259
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change breaks a custom ISO installer that we use on embedded PCs.  Details:

- Computer is a Adlink LEC-AL3930 (intel Atom processor)
- We write the ISO image to a USB drive with `dd`.
- With this grub update the system hangs at the BIOS screen.
- If I backup one commit, the USB drive boots fine.
