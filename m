From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Provide consistent user experience (style)
Date: Wed, 13 Apr 2022 17:54:48 +0000
Message-ID: <168513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168513
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

We should provide a consistent user experience when it comes to design. In this issue i focus on graphical design.

Right now it's a total mess.

### Desktop background

Some desktops use their default background (GNOME, Plasma5, Xfce, MATE, Enlightenment, LXQt, Lumina). Others use a NixOS background (Pantheon, Cinnamon).

There is a PR for GNOME to use a NixOS background, but it's a different background: https://github.com/NixOS/nixpkgs/pull/166096

It would be great to have a simple background (logo in middle, color background, optionally with gradient) and a more complex (like https://github.com/NixOS/nixos-artwork/blob/master/bootloader/isolinux/bios-boot.png). In light and dark mode.

### NixOS Logo

There are many versions of the NixOS logo used all over the place. We should stick to official logos and use them consistently.

Have clear rules when to use which version and follow them.

We need color and monochrome version, for bright and dark background.

This is a start, but i think it needs improvement: https://github.com/NixOS/nixos-artwork/tree/master/logo

### Theme / Style

There are many different styles used.

For example in boot screens. GRUB, systemd-boot, isolinux look completely different. I think they should look the same when technical possible.

Related: https://github.com/NixOS/nixpkgs/issues/168434

The style should be in line with website, documentation, videos, twitter profile picture, ...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168513
