From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/qemu-vm: refactor bootDisk using make-disk-image
Date: Fri, 14 Apr 2023 12:08:26 +0000
Message-ID: <207039.c1508407066@nixpkgs.nixlore.dev>
In-Reply-To: <207039@nixpkgs.nixlore.dev>
References: <207039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207039#issuecomment-1508407066
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > cc @pwaller as I am undoing a part of your commit.
> 
> Thanks for the ping. `persistBootDevice` was only added to support being able to test that changing initrd secrets worked: https://github.com/NixOS/nixpkgs/pull/209156/files#diff-f55c5820b08601bdf7bd294c16d34ca5fe2f8cfa304e5a2f8f55787fb6fb5d99
> 
> If this test is still passing (it uses `grub-reboot` to select the boot entry, which I presume is persisted somehow in your changes) then I don't see a problem.

Indeed, that's the case now, it is still passing.
