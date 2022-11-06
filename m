From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot tests failing on aarch64-linux on Hydra
Date: Sun, 06 Nov 2022 21:19:57 +0000
Message-ID: <199843.c1304896402@nixpkgs.nixlore.dev>
In-Reply-To: <199843@nixpkgs.nixlore.dev>
References: <199843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199843#issuecomment-1304896402
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I remember when I first implemented EFI support for aarch64 in qemu-vm.nix I had to bump the disk size from 40M to 60M, so it wouldn't be too surprising if it needs another bump in size again.
