From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Processes started by cross emulator can't exec other binaries (?)
Date: Thu, 10 Jun 2021 10:05:14 +0000
Message-ID: <119885.c858491472@nixpkgs.nixlore.dev>
In-Reply-To: <119885@nixpkgs.nixlore.dev>
References: <119885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119885#issuecomment-858491472
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to [Qemu docs](https://wiki.archlinux.org/title/QEMU#QEMU_variants) we're using `qemu-${arch}` which is user emulation, but you could try with `qemu-system-${arch}` which is full emulation but slower.

I'm new to all this so I might be wrong :)
