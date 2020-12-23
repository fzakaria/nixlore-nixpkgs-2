From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: fix "nixos-rebuild build-vm-with-bootloader" for EFI systems
Date: Wed, 23 Dec 2020 20:26:34 +0000
Message-ID: <107275.c750460607@nixpkgs.nixlore.dev>
In-Reply-To: <107275@nixpkgs.nixlore.dev>
References: <107275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107275#issuecomment-750460607
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reverted this merge.  It was blocking the channel which is very far behind ATM, so I didn't even try understanding the problem.  Please test `nixosTests.installer.simpleUefiSystemdBoot` before merging again.
