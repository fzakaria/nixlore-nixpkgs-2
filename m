From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.loader.efi.efiSysMountPoint doesn't work as expected
Date: Sun, 20 Mar 2022 02:26:34 +0000
Message-ID: <127727.c1073151475@nixpkgs.nixlore.dev>
In-Reply-To: <127727@nixpkgs.nixlore.dev>
References: <127727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127727#issuecomment-1073151475
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just hit this myself. I'd like to see this fixed too, though I might be more inclined to spend my effort on a different approach to generation/bootloader handling by adding grub2 support to 'bootspec' but that's just a dream right now.

I sort of have a little bit of a loose undefined list in my head --  We are also inconsistent about how grub is installed into a subdirectory when bootloaderId is set or unset. This stuff was noticed when I wrote a module to enable secure boot by using Fedora's shim and then using mokutil to disable secondary verification.
