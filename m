From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2: fix cross-compilation
Date: Fri, 12 Feb 2021 08:38:19 +0000
Message-ID: <112857.c778057620@nixpkgs.nixlore.dev>
In-Reply-To: <112857@nixpkgs.nixlore.dev>
References: <112857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112857#issuecomment-778057620
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spurious ofborg failure
```
machine # warning: unable to download 'https://ftpmirror.gnu.org/binutils/binutils-2.35.1.tar.bz2': Couldn't resolve host name (6); retrying in 2712 ms
machine # error: unable to download 'https://salsa.debian.org/debian/keyutils/raw/4cecffcb8e2a2aa4ef41777ed40e4e4bcfb2e5bf/debian/patches/Make-build-reproducible.patch': Couldn't resolve host name (6)
machine # builder for '/nix/store/f450ks5xaq790h43nc5r78x69cr4721q-Make-build-reproducible.patch.drv' failed with exit code 1
```
Let's try if we can restart it
@GrahamcOfBorg test installer.simple installer.grub1 installer.simpleUefiGrub
