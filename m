From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: specialisations - consistent bootloader support
Date: Thu, 13 Jan 2022 22:40:45 +0000
Message-ID: <154949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154949
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
From a quick skim of the bootloader generators and the real world systems I have around me, it appears that our 3 primary bootloader configuration generators act differently with respect to specialisations:

1. Grub will output entries for specialisations, for only the most recent generation.
2. Systemd-Boot will output entries for specialisations for every generation
3. Extlinux does not do anything with specialisations whatsoever.

I plan to hack in quick specialisation support for the extlinux generator, and I plan to add entries for specialisations for all generations.

But I wanted to open this to track, we might want to be more consistent.

(Note to self, see if this work should just be moved to and done in bootspec?)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154949
