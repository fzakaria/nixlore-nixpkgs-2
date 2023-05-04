From: "jankaifer" <jankaifer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireplumber: Failed to open media device at /dev/media0: No such file or directory
Date: Thu, 04 May 2023 06:39:00 +0000
Message-ID: <229727.c1534163481@nixpkgs.nixlore.dev>
In-Reply-To: <229727@nixpkgs.nixlore.dev>
References: <229727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229727#issuecomment-1534163481
X-GitHub-Login: jankaifer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just looked into which device is resetting, and it's my fingerprint sensor Goodix.
```
[    1.952382] usb 1-9: New USB device strings: Mfr=1, Product=2, SerialNumber=3
[    1.952383] usb 1-9: Product: Goodix USB2.0 MISC
[    1.952384] usb 1-9: Manufacturer: Goodix Technology Co., Ltd.
[    1.952384] usb 1-9: SerialNumber: UIDF9285E55_XXXX_MOC_B0
...
[   14.047056] usb 1-9: reset full-speed USB device number 2 using xhci_hcd
[   15.749491] usb 1-9: reset full-speed USB device number 2 using xhci_hcd
```
