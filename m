From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: 2.0.4 -> 2.0.6-rc1
Date: Sat, 13 Mar 2021 01:13:47 +0000
Message-ID: <115310.c797839804@nixpkgs.nixlore.dev>
In-Reply-To: <115310@nixpkgs.nixlore.dev>
References: <115310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115310#issuecomment-797839804
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this on my UEFI desktop and it still boots. The logs looks, as usual, unnecessarily concerning. I'm not sure why the `/share/locale` directory is missing.

```
Installing for x86_64-efi platform.
/nix/store/bfkhdxc7s79c40vfkz3y5zgzwr9kqqw1-grub-2.06-rc1/sbin/grub-install: warning: cannot open directory `/nix/store/bfkhdxc7s79c40vfkz3y5zgzwr9kqqw1-grub-2.06-rc1/share/locale': No such file or directory.
You have a memory leak (not released memory pool):
[0x18c68d0] dtree
Internal error: Unreleased memory pool(s) found.
You have a memory leak (not released memory pool):
[0x18c68d0] dtree
Internal error: Unreleased memory pool(s) found.
You have a memory leak (not released memory pool):
[0x18c68d0] dtree
Internal error: Unreleased memory pool(s) found.
You have a memory leak (not released memory pool):
[0x18c68d0] dtree
Internal error: Unreleased memory pool(s) found.
You have a memory leak (not released memory pool):
[0x18c68d0] dtree
Internal error: Unreleased memory pool(s) found.
You have a memory leak (not released memory pool):
[0x18c68d0] dtree
Internal error: Unreleased memory pool(s) found.
Installation finished. No error reported.
```
