From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regression: Blank black screen when booting into unstable ISO (minimal/plasma/gnome) after flashing with Rufus
Date: Tue, 01 Aug 2023 12:21:47 +0000
Message-ID: <245915.c1660204242@nixpkgs.nixlore.dev>
In-Reply-To: <245915@nixpkgs.nixlore.dev>
References: <245915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245915#issuecomment-1660204242
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built a systemd-boot ISO image here: https://github.com/NixOS/nixpkgs/pull/246441

To test, just check out this branch and run `nix-build nixos/release.nix -A iso_minimal.x86_64-linux` for example, you will get a minimal ISO for x86_64-linux with a systemd-boot for UEFI.

This is experimental, and I am interested to understand if this fixes the issue for you, I can also provide you with this pre-built ISO: https://files.lahfa.xyz/nixos/nixos-minimal-23.11pre130979.gfedcba-x86_64-linux.iso
