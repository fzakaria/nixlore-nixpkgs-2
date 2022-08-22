From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Mon, 22 Aug 2022 20:44:38 +0000
Message-ID: <187639.c1222991660@nixpkgs.nixlore.dev>
In-Reply-To: <187639@nixpkgs.nixlore.dev>
References: <187639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187639#issuecomment-1222991660
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I think you wrote the initial `qemu-vm` module and the boot disk generation code.
It included a provision to support GRUB v0.97: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/qemu-vm.nix#L274-L275 — am I right this is not needed anymore and can be dropped in this PR?
