From: "micaplush" <micaplush@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/qemu-vm: allow use without a disk image
Date: Sun, 26 Feb 2023 01:11:28 +0000
Message-ID: <206839.c1445240191@nixpkgs.nixlore.dev>
In-Reply-To: <206839@nixpkgs.nixlore.dev>
References: <206839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206839#issuecomment-1445240191
X-GitHub-Login: micaplush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay! Nevermind I thought overriding the default filesystems wouldn't work that way but I just tried it with `nixos/tests/non-default-filesystems.nix` on [`master`](https://github.com/NixOS/nixpkgs/blob/4e7604d35012de06712dd1ebd90588ad3dc37e37/nixos/tests/non-default-filesystems.nix) and on this branch and it passes on both. I haven't tried `nixos-rebuild buld-vm` but I guess it's the same. So I have nothing to add here.
