From: "byrongibson" <byrongibson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [SOLVED] mirroredBoots with / on tmpfs build error: Failed to get blkid info (returned 512) for / on tmpfs at /nix/store/<hash>-install-grub.pl line 202
Date: Wed, 22 Sep 2021 04:29:31 +0000
Message-ID: <130125.c924574076@nixpkgs.nixlore.dev>
In-Reply-To: <130125@nixpkgs.nixlore.dev>
References: <130125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130125#issuecomment-924574076
X-GitHub-Login: byrongibson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a slightly updated build error now, says the same thing but with a bit more info:

````
...
evaluating file '/nix/store/xkjafds79w6s17nf0jkzdcfw09b1s2zj-nixos-21.05.3248.6120ac5cd20/nixos/pkgs/tools/misc/grub/2.0x.nix'
evaluating file '/nix/store/xkjafds79w6s17nf0jkzdcfw09b1s2zj-nixos-21.05.3248.6120ac5cd20/nixos/pkgs/development/tools/gnulib/default.nix'
updating GRUB 2 menu...
installing the GRUB 2 EFI boot loader into /boot1...
Installing for x86_64-efi platform.
/nix/store/8dkfnl4k7vjr5f88kbh389i61ympvrnd-grub-2.06/sbin/grub-install: warning: cannot open directory `/nix/store/8dkfnl4k7vjr5f88kbh389i61ympvrnd-grub-2.06/share/locale': No such file or directory.
Installation finished. No error reported.
updating GRUB 2 menu...
installing the GRUB 2 EFI boot loader into /boot2...
Installing for x86_64-efi platform.
/nix/store/8dkfnl4k7vjr5f88kbh389i61ympvrnd-grub-2.06/sbin/grub-install: warning: cannot open directory `/nix/store/8dkfnl4k7vjr5f88kbh389i61ympvrnd-grub-2.06/share/locale': No such file or directory.
Installation finished. No error reported.
updating GRUB 2 menu...
Failed to get blkid info (returned 512) for / on tmpfs at /nix/store/xh1sd9ms5b2ixhz61qqiz07j2b9xv4z9-install-grub.pl line 202.
warning: error(s) occurred while switching to the new configuration
````
