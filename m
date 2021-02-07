From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwinfo: 21.71 -> 21.72
Date: Sun, 07 Feb 2021 03:14:16 +0000
Message-ID: <111901.c774583375@nixpkgs.nixlore.dev>
In-Reply-To: <111901@nixpkgs.nixlore.dev>
References: <111901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111901#issuecomment-774583375
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on aarch64. LGTM.

```
[root@dione:/etc/nixos/nixpkgs]# ./result/bin/hwinfo --short
cpu:                                                            
                       CPU
                       CPU
                       CPU
                       CPU
keyboard:
  /dev/ttyS0           serial console
network:
  wlan0                ARM Ethernet controller
                       Broadcom BCM43430 WLAN card
network interface:
  br-vlan120           Ethernet network interface
  vlan120              Ethernet network interface
  vlan100              Ethernet network interface
  wlan0                WLAN network interface
  lo                   Loopback network interface
  eth0                 Ethernet network interface
disk:
  /dev/ram2            Disk
  /dev/ram0            Disk
  /dev/ram9            Disk
  /dev/mmcblk0         Disk
  /dev/ram14           Disk
  /dev/ram7            Disk
  /dev/ram12           Disk
  /dev/ram5            Disk
  /dev/ram10           Disk
  /dev/ram3            Disk
  /dev/ram1            Disk
  /dev/ram15           Disk
  /dev/sda             Samsung SSD 850 EVO 120G
  /dev/ram8            Disk
  /dev/ram13           Disk
  /dev/ram6            Disk
  /dev/ram11           Disk
  /dev/ram4            Disk
                       ASMedia Name: ASM1051E SATA 6Gb/s bridge, ASM1053E SATA 6Gb/s bridge, ASM1153 SATA 3Gb/s bridge, ASM1153E SATA 6Gb/s bridge
partition:
  /dev/mmcblk0p1       Partition
  /dev/sda1            Partition
usb controller:
                       VIA VL805 USB 3.0 Host Controller
bridge:
                       Broadcom PCI bridge
hub:
                       Linux Foundation 2.0 root hub
                       VIA Hub
                       Linux Foundation 3.0 root hub
memory:
                       Main Memory
unknown:
                       Broadcom BCM43430 WLAN card
                       Broadcom BCM43430 WLAN card
  /dev/ttyUSB0         Silicon CP210x UART Bridge
```
