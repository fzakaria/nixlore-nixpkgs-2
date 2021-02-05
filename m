From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AX200 Bluetooth doesn't work on NixOS
Date: Fri, 05 Feb 2021 03:43:26 +0000
Message-ID: <93452.c773766454@nixpkgs.nixlore.dev>
In-Reply-To: <93452@nixpkgs.nixlore.dev>
References: <93452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93452#issuecomment-773766454
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to Ubuntu 20.10 and now I see the same firmware revision as you and Bluetooth still seems to work:

```
[   37.008795] Bluetooth: Core ver 2.22
[   37.008809] Bluetooth: HCI device and connection manager initialized
[   37.008811] Bluetooth: HCI socket layer initialized
[   37.008813] Bluetooth: L2CAP socket layer initialized
[   37.008815] Bluetooth: SCO socket layer initialized
[   37.022877] Bluetooth: hci0: Firmware revision 0.0 build 121 week 36 2020
[   39.644021] Bluetooth: BNEP (Ethernet Emulation) ver 1.3
[   39.644022] Bluetooth: BNEP filters: protocol multicast
[   39.644025] Bluetooth: BNEP socket layer initialized
[   68.955124] Bluetooth: RFCOMM TTY layer initialized
[   68.955129] Bluetooth: RFCOMM socket layer initialized
[   68.955132] Bluetooth: RFCOMM ver 1.11
```

The Driver in the lsusb is just the root USB hub to whose USB header on the motherboard we connected the Bluetooth part so that will obviously be motherboard specific.

If I recall correctly, it needs to be USB 2 header either way.
