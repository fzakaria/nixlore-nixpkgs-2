From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] iso-image: Fix issues with UEFI installer image
Date: Sun, 23 May 2021 01:33:33 +0000
Message-ID: <124076.c846487187@nixpkgs.nixlore.dev>
In-Reply-To: <124076@nixpkgs.nixlore.dev>
References: <124076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124076#issuecomment-846487187
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hyperfekt yeah, I pushed it eagerly, and then I figured out that reproduces the themeing issue.

When booted with that root things are awfully broken... `ls /EFI/boot/grub-theme` doesn't work. But manually running `set root=(hd0)` and it works just fine.
