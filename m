From: "Robertof" <Robertof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Raspberry Pi 4B SD-Card Install Image
Date: Wed, 05 Aug 2020 17:14:21 +0000
Message-ID: <93824.c669318948@nixpkgs.nixlore.dev>
In-Reply-To: <93824@nixpkgs.nixlore.dev>
References: <93824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93824#issuecomment-669318948
X-GitHub-Login: Robertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, the Debian maintainers decided to backport the QEMU fix @mohe2015 [mentioned](https://git.qemu.org/?p=qemu.git;a=commit;h=d8c08b1e6c7b1a5be1ec70e339437823a41b1946) in their stable QEMU 5.0 package ([original issue](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=965109)). Perhaps we can reuse the same patch and apply it on top of the current QEMU 5 package in `nixpkgs`?

https://sources.debian.org/patches/qemu/1:5.0-14/linux-user-refactor-ipc-syscall-and-support-of-semtimedop.patch/
