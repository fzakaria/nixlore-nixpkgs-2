From: "mystica555" <mystica555@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SuperMicro IPMI seems to be incompatible with NixOS installer's UEFI bootloader
Date: Tue, 20 Sep 2022 03:20:02 +0000
Message-ID: <191999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191999
X-GitHub-Login: mystica555
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The Minimal ISO i downloaded nixos-minimal-22.05.3147.b47d4447dc2-x86_64-linux.iso uses a very strange looking and unusable UEFI boot menu interface.

### Steps To Reproduce
Steps to reproduce the behavior:
1. ... write ISO to usb
2. ... boot USB in UEFI mode
3. ... Find that arrow keys are VERY laggy, hitting 'e' doesnt edit the menu entry, instead goes to black screen.

### Expected behavior
An actual working UEFI boot menu, like Grub2 or Syslinux provide.

I can't get it to boot at all in UEFI mode. Fix it, and ideally change the stupid nonworking GUI boot menu software you are using now because IT DOES NOT WORK.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191999
