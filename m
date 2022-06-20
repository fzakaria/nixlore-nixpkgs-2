From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firmware for Realtek RTL8761BU bluetooth chip
Date: Mon, 20 Jun 2022 00:37:46 +0000
Message-ID: <178284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178284
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**RTL8761BU** is a Realtek bluetooth chip.

When plugging in an Asus USB-BT500 bluetooth dongle on NixOS 22.05, the firmware is not found:

```
[   77.088183] usb 3-1: new full-speed USB device number 4 using uhci_hcd
[   77.388181] usb 3-1: New USB device found, idVendor=0b05, idProduct=190e, bcdDevice= 2.00
[   77.388185] usb 3-1: New USB device strings: Mfr=1, Product=2, SerialNumber=3
[   77.388186] usb 3-1: Product: ASUS USB-BT500
[   77.388187] usb 3-1: Manufacturer: Realtek
[   77.388187] usb 3-1: SerialNumber: 00E04C239987
[   77.397433] Bluetooth: hci0: RTL: examining hci_ver=0a hci_rev=000b lmp_ver=0a lmp_subver=8761
[   77.400525] Bluetooth: hci0: RTL: rom_version status=0 version=1
[   77.400527] Bluetooth: hci0: RTL: loading rtl_bt/rtl8761bu_fw.bin
[   77.400544] bluetooth hci0: Direct firmware load for rtl_bt/rtl8761bu_fw.bin failed with error -2
[   77.400546] Bluetooth: hci0: RTL: firmware file rtl_bt/rtl8761bu_fw.bin not found
```

That error happens even with `rtl8761b-firmware` installed. The `*b` and `*bu` chips require different firmware.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/178284
