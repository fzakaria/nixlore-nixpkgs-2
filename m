From: "uzytkownik" <uzytkownik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SD card does not boot on Raspberry PI 4 (or at least uart does not work)
Date: Mon, 30 Jan 2023 04:05:37 +0000
Message-ID: <213504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213504
X-GitHub-Login: uzytkownik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When booting the system hangs after 'Starting kernel...':

```
Retrieving file: /boot/extlinux/../nixos/wypcmxwhqdpx78vw9xiqxgcmvkdlwha5-initrd-linux-5.15.90-initrd
Retrieving file: /boot/extlinux/../nixos/pz72mib07l57s2nrknbrirs0qdfw24dl-linux-5.15.90-Image
append: init=/nix/store/rimzkr9pydqwk8h7cyrp918h3v59bhs7-nixos-system-nixos-22.11.2117.22c4a7a4796/init console=ttyS0,115200n8 console=ttyAMA0,115200n8 console=tty0 nohibernate loglevel=7
Retrieving file: /boot/extlinux/../nixos/pz72mib07l57s2nrknbrirs0qdfw24dl-linux-5.15.90-dtbs/broadcom/bcm2711-rpi-4-b.dtb
Moving Image from 0x80000 to 0x200000, end=3580000
## Flattened Device Tree blob at 04700000
   Booting using the fdt blob at 0x4700000
   Using Device Tree in place at 0000000004700000, end 000000000470c2a2

Starting kernel ...
```

If RPI is connected to computer, it cannot enumerate USB devices. This does not happen with Raspberry OS image.

This happens both on stable and unstable.

### Steps to reproduce

1. Download SD image from hydra
2. dd it on SD card
3. Try to boot it

## Technical details

N/A. Cannot boot system

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213504
