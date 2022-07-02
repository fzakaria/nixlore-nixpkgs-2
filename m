From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `qemu-system-x86_64` on `aarch64-darwin` using Rosetta 2?
Date: Sat, 02 Jul 2022 17:35:33 +0000
Message-ID: <148768.c1172933375@nixpkgs.nixlore.dev>
In-Reply-To: <148768@nixpkgs.nixlore.dev>
References: <148768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148768#issuecomment-1172933375
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rosetta2 doesn't offer virtualisation support; you can't use it to virtualise VMs.

Apple's solution in OS13 is to offer a rosetta2 Linux binary that Linux VMs can mount via virtio and register via binfmt to run x86_64 Linux binaries through it.
