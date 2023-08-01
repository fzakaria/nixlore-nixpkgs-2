From: "chasecaleb" <chasecaleb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iso-image: extract GRUB EFI boot logic and offer systemd-boot as an alternative
Date: Tue, 01 Aug 2023 18:52:38 +0000
Message-ID: <246441.c1660899525@nixpkgs.nixlore.dev>
In-Reply-To: <246441@nixpkgs.nixlore.dev>
References: <246441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246441#issuecomment-1660899525
X-GitHub-Login: chasecaleb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I commented on #245915, this makes UEFI bootable for me. I can't boot the latest nixos-unstable minimal ISO (https://releases.nixos.org/nixos/unstable/nixos-23.11pre509514.9e1960bc196b/nixos-minimal-23.11pre509514.9e1960bc196b-x86_64-linux.iso) on VMware Workstation with UEFI, which has been an ongoing issue for roughly a month or so. The ISO @RaitoBezarius built from this PR (https://files.lahfa.xyz/nixos/nixos-minimal-23.11pre130979.gfedcba-x86_64-linux.iso) works, so nice job.

I'd love to see this merged as soon as possible because of the impact of this bug. I'm not a nixpkgs maintainer, but if there's anything that I can do to help make it happen please ping me.
