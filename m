From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrysalis: 0.8.5 -> 0.8.6
Date: Sat, 02 Oct 2021 11:59:53 +0000
Message-ID: <140267.c932739979@nixpkgs.nixlore.dev>
In-Reply-To: <140267@nixpkgs.nixlore.dev>
References: <140267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140267#issuecomment-932739979
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Successfully flashed an Atreus with this build:
```
usb 3-1: new full-speed USB device number 14 using xhci_hcd
usb 3-1: New USB device found, idVendor=1209, idProduct=2303, bcdDevice= 1.00
usb 3-1: New USB device strings: Mfr=1, Product=2, SerialNumber=3
usb 3-1: Product: Atreus
usb 3-1: Manufacturer: Keyboardio
usb 3-1: SerialNumber: CatreusE
input: Keyboardio Atreus as /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.2/0003:1209:2303.0005/input/input24
hid-generic 0003:1209:2303.0005: input,hidraw2: USB HID v1.01 Mouse [Keyboardio Atreus] on usb-0000:00:14.0-1/input2
input: Keyboardio Atreus System Control as /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.3/0003:1209:2303.0006/input/input25
input: Keyboardio Atreus Keyboard as /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.3/0003:1209:2303.0006/input/input26
input: Keyboardio Atreus Consumer Control as /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.3/0003:1209:2303.0006/input/input27
input: Keyboardio Atreus Mouse as /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.3/0003:1209:2303.0006/input/input28
hid-generic 0003:1209:2303.0006: input,hidraw3: USB HID v1.01 Keyboard [Keyboardio Atreus] on usb-0000:00:14.0-1/input3
input: Keyboardio Atreus as /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.4/0003:1209:2303.0007/input/input29
hid-generic 0003:1209:2303.0007: input,hidraw4: USB HID v1.01 Keyboard [Keyboardio Atreus] on usb-0000:00:14.0-1/input4
cdc_acm 3-1:1.0: ttyACM0: USB ACM device
usbcore: registered new interface driver cdc_acm
cdc_acm: USB Abstract Control Model driver for USB modems and ISDN adapters
usb 3-1: USB disconnect, device number 14
usb 3-1: new full-speed USB device number 15 using xhci_hcd
usb 3-1: New USB device found, idVendor=1209, idProduct=2302, bcdDevice= 0.01
usb 3-1: New USB device strings: Mfr=2, Product=1, SerialNumber=3
usb 3-1: Product: Atreus Bootloader
usb 3-1: Manufacturer: Keyboardio
usb 3-1: SerialNumber: atreus
cdc_acm 3-1:1.0: ttyACM0: USB ACM device
usb 3-1: USB disconnect, device number 15
usb 3-1: new full-speed USB device number 16 using xhci_hcd
usb 3-1: New USB device found, idVendor=1209, idProduct=2303, bcdDevice= 1.00
usb 3-1: New USB device strings: Mfr=1, Product=2, SerialNumber=3
usb 3-1: Product: Atreus
usb 3-1: Manufacturer: Keyboardio
usb 3-1: SerialNumber: CatreusE
cdc_acm 3-1:1.0: ttyACM0: USB ACM device
input: Keyboardio Atreus as /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.2/0003:1209:2303.0008/input/input30
hid-generic 0003:1209:2303.0008: input,hidraw2: USB HID v1.01 Mouse [Keyboardio Atreus] on usb-0000:00:14.0-1/input2
input: Keyboardio Atreus System Control as /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.3/0003:1209:2303.0009/input/input31
input: Keyboardio Atreus Keyboard as /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.3/0003:1209:2303.0009/input/input32
input: Keyboardio Atreus Consumer Control as /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.3/0003:1209:2303.0009/input/input33
input: Keyboardio Atreus Mouse as /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.3/0003:1209:2303.0009/input/input34
hid-generic 0003:1209:2303.0009: input,hidraw3: USB HID v1.01 Keyboard [Keyboardio Atreus] on usb-0000:00:14.0-1/input3
input: Keyboardio Atreus as /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.4/0003:1209:2303.000A/input/input35
hid-generic 0003:1209:2303.000A: input,hidraw4: USB HID v1.01 Keyboard [Keyboardio Atreus] on usb-0000:00:14.0-1/input4
```
