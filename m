From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vm-test-run-boot-bios-usb blocker
Date: Tue, 09 Feb 2021 13:39:06 +0000
Message-ID: <104642.c775942523@nixpkgs.nixlore.dev>
In-Reply-To: <104642@nixpkgs.nixlore.dev>
References: <104642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104642#issuecomment-775942523
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Again. 
[x4n2vxfgclx1zzprfkmr265g6q6rrxkc-vm-test-run-boot-bios-usb.drv.txt](https://github.com/NixOS/nixpkgs/files/5951673/x4n2vxfgclx1zzprfkmr265g6q6rrxkc-vm-test-run-boot-bios-usb.drv.txt)

```
Loading /boot/bzImage... ok
machine # Loading /boot/initrd...CHS: Error 0c00 reading sector 57679 (28/19/35)
machine # EDD: Error 0c00 reading sector 57679
machine # CHS: Error 0c00 reading sector 82409 (40/28/6)
machine # EDD: Error 0c00 reading sector 82409
machine # ok
machine # cProbing EDD (edd=off to disable)... ok
machine # c[    0.000000] Linux version 5.4.95 (nixbld@localhost) (gcc version 9.3.0 (GCC)) #1-NixOS SMP Wed Feb 3 22:26:02 UTC 2021
```

```
...
machine # [    0.766507] RAMDISK: gzip image found at block 0
machine # [    0.786010] RAMDISK: incomplete write (17403 != 27596)
machine # [    0.787236] write error
...
```


This issue may show selection bias because I only check 20.09.
