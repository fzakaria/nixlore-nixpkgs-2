From: "skykanin" <skykanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: nvidia module requires `pkgsi686Linux.nvidia-vaapi-driver` to be built
Date: Fri, 07 Jul 2023 15:16:13 +0000
Message-ID: <241539.c1625566994@nixpkgs.nixlore.dev>
In-Reply-To: <241539@nixpkgs.nixlore.dev>
References: <241539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241539#issuecomment-1625566994
X-GitHub-Login: skykanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have `/tmp` mounted on a separate partition or disk:
```
$ lsblk

NAME        MAJ:MIN RM   SIZE RO TYPE MOUNTPOINTS
sda           8:0    0   7.3T  0 disk 
└─sda1        8:1    0   7.3T  0 part /mnt/media2
sdb           8:16   0   1.8T  0 disk 
├─sdb1        8:17   0   128M  0 part 
└─sdb2        8:18   0   1.8T  0 part /mnt/media
sdc           8:32   0 931.5G  0 disk 
├─sdc1        8:33   0   600M  0 part /boot
└─sdc2        8:34   0 930.9G  0 part /nix/store
                                      /
sdd           8:48   0 232.9G  0 disk 
nvme0n1     259:0    0 465.8G  0 disk 
├─nvme0n1p1 259:1    0    16M  0 part 
├─nvme0n1p2 259:2    0 465.2G  0 part /mnt/win
└─nvme0n1p3 259:3    0   528M  0 part 
```
