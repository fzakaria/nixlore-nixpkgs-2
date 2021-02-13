From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.installer: fix non-zfs grub tests
Date: Sat, 13 Feb 2021 04:47:55 +0000
Message-ID: <112961.c778562962@nixpkgs.nixlore.dev>
In-Reply-To: <112961@nixpkgs.nixlore.dev>
References: <112961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112961#issuecomment-778562962
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

arm64 tester ran out of space:
```
machine # /nix/store/sy446046vxwlk6ya5012rx3cvx12wmp8-grub-2.04/sbin/grub-install: error: cannot copy `/nix/store/sy446046vxwlk6ya5012rx3cvx12wmp8-grub-2.04/share/grub/unicode.pf2' to `/boot/grub/fonts/unicode.pf2': No space left on device.
machine # /nix/store/hz5q3qifivm19q4bqxi3qqf8vw43zrgj-install-grub.pl: installation of GRUB EFI into /boot failed: No such file or directory
```
