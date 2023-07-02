From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: 2.06 -> unstable-2023-07-03
Date: Sun, 02 Jul 2023 22:52:01 +0000
Message-ID: <240887.c1616920920@nixpkgs.nixlore.dev>
In-Reply-To: <240887@nixpkgs.nixlore.dev>
References: <240887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240887#issuecomment-1616920920
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When switching I received an error about locale (not present on previous config)

```
updating GRUB 2 menu...
installing the GRUB 2 boot loader into /boot...
Installing for x86_64-efi platform.
/nix/store/kgyhiwrnv6vf17gv5rdyav4apgi6bayh-grub-unstable-2023-06-23/sbin/grub-install: warning: cannot open directory `/nix/store/kgyhiwrnv6vf17gv5rdyav4apgi6bayh-grub-unstable-2023-06-23/share/locale': No such file or directory.
Installation finished. No error reported.
```
