From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZFS kernel modules have ballooned in size
Date: Thu, 07 Oct 2021 10:29:46 +0000
Message-ID: <140851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140851
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #127922, the size of the ZFS kernel modules have increased massively.  For example, zfs.ko.xz was 881K prior to that change, and is now 9.4M.  This is a big problem for ZFS users with small /boot partitions, because assuming a zpool is the rest of the disk, it's not possible to shrink the zpool to add more space to /boot, so updates are just impossible.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140851
