From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualized hosts failing to start guest VM after qemu update 6.0.0 -> 6.1.0
Date: Thu, 14 Oct 2021 04:55:33 +0000
Message-ID: <141596.c942946435@nixpkgs.nixlore.dev>
In-Reply-To: <141596@nixpkgs.nixlore.dev>
References: <141596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141596#issuecomment-942946435
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds with 988da51d9c49a1d43fe28a5f92394f5dbc16eede for me:
```
Formatting '/nix/store/7mgz4k6fhs9ra3ylgv65prwpx77z219m-singularity-image-r-singularity-aus-bio.img/disk-image.qcow2', fmt=qcow2 cluster_size=65536 extended_l2=off compression_type=zlib size=1073741824 lazy_refcounts=off refcount_bits=16
SeaBIOS (version rel-1.14.0-0-g155821a1990b-prebuilt.qemu.org)


iPXE (http://ipxe.org) 00:03.0 CA00 PCI2.10 PnP PMM+1FF8EEF0+1FEEEEF0 CA00
Press Ctrl-B to configure iPXE (PCI 00:03.0)...^M                                                                               


Booting from ROM...
Probing EDD (edd=off to disable)... ok
loading kernel modules...
mounting Nix store...
qemu-system-x86_64: warning: 9p: degraded performance: a reasonable high msize should be chosen on client/guest side (chosen msize is <= 8192). See https://wiki.qemu.org/Documentation/9psetup#msize for details.
mounting host's temporary directory...
starting stage 2 (/nix/store/h06n3mqcvwf01ni9gk9a7612rr7abcgc-vm-run-stage2)
mke2fs 1.46.2 (28-Feb-2021)
Discarding device blocks: done                            
Creating filesystem with 262144 4k blocks and 65536 inodes
Filesystem UUID: ccc2f9a7-8d46-4d14-a68b-a144cfdafaba
Superblock backups stored on blocks: 
        32768, 98304, 163840, 229376

Allocating group tables: done                            
Writing inode tables: done                            
Creating journal (8192 blocks): done
Writing superblocks and filesystem accounting information: done

INFO:    Starting build...
INFO:    Creating SIF file...
INFO:    Build complete: /nix/store/7mgz4k6fhs9ra3ylgv65prwpx77z219m-singularity-image-r-singularity-aus-bio.img
[   21.061372] reboot: Power down
```
What hardware are you on?
