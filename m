From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.installer: fix non-zfs grub tests
Date: Thu, 18 Feb 2021 08:16:15 +0000
Message-ID: <112961.c781142154@nixpkgs.nixlore.dev>
In-Reply-To: <112961@nixpkgs.nixlore.dev>
References: <112961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112961#issuecomment-781142154
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the aarch64 builder runs out of space. Not sure what to do..

```
machine # updating GRUB 2 menu...
machine # installing the GRUB 2 EFI boot loader into /boot...
machine # Installing for arm64-efi platform.
machine # /nix/store/sy446046vxwlk6ya5012rx3cvx12wmp8-grub-2.04/sbin/grub-install: error: cannot copy `/nix/store/sy446046vxwlk6ya5012rx3cvx12wmp8-grub-2.04/share/grub/unicode.pf2' to `/boot/grub/fonts/unicode.pf2': No space left on device.
machine # /nix/store/hz5q3qifivm19q4bqxi3qqf8vw43zrgj-install-grub.pl: installation of GRUB EFI into /boot failed: No such file or directory
```
