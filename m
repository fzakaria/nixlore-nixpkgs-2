From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature Request: boot.loader.systemd-boot.mirroredBoots
Date: Sat, 25 Dec 2021 23:26:58 +0000
Message-ID: <152155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152155
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am installing NixOS on ZFS mirror pool (with two disks), with an EFI partition on each disk.
```
Number  Start   End     Size    File system     Name     Flags
 3      1049kB  537MB   536MB   fat32           ESP      boot, esp
 1      537MB   45.1GB  44.6GB                  primary
 2      45.1GB  53.7GB  8589MB  linux-swap(v1)  primary  swap
```
With GRUB, I could use the `boot.loader.grub.mirroredBoots` option, but I would prefer to use `systemd-boot`, so I am manually syncing the EFI partition on disk 1 to disk 2 after making changes.  It would be nice to have an equivalent to this option for `systemd-boot`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152155
