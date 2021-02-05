From: "jeblad" <jeblad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AX200 Bluetooth doesn't work on NixOS
Date: Fri, 05 Feb 2021 01:12:32 +0000
Message-ID: <93452.c773711432@nixpkgs.nixlore.dev>
In-Reply-To: <93452@nixpkgs.nixlore.dev>
References: <93452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93452#issuecomment-773711432
X-GitHub-Login: jeblad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps this is non-comparable, the first could be just the loader while the latter is the actual firmware, but I find it interesting.

This work (from jtojnar)

```
Bluetooth: hci0: Bootloader revision 0.3 build 0 week 24 2017
```

This doesn't work (from my own box)

```
Bluetooth: hci0: Firmware revision 0.0 build 121 week 36 2020
```

Perhaps something broke?

There is also a difference where this work (from jtojnar)

```
Driver=xhci_hcd/14p
```

This doesn't work (from my own box)

```
Driver=ohci_pci/3p
```

Could be some implicit dependency that isn't spelled out. I can make a cable to loop back USB3 from the back plane, if necessary, I don't have an available internal connector for USB3.
