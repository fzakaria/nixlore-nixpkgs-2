From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Initrd improvements
Date: Sun, 13 Dec 2020 00:50:23 +0000
Message-ID: <97145.c743928075@nixpkgs.nixlore.dev>
In-Reply-To: <97145@nixpkgs.nixlore.dev>
References: <97145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97145#issuecomment-743928075
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> grub seems to be giving the kernel two initramfs files…

I have not verified this assumption, so sorry if I'm wrong.

Wouldn't there be no differences between a "pre-appended" initramfs file (`cat initramfs1 initramfs2 > initramfs`) and the bootloader appending in-memory?
