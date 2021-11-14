From: "zbskii" <zbskii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installation Iso dropping into grub prompt on boot
Date: Sun, 14 Nov 2021 22:53:54 +0000
Message-ID: <146041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146041
X-GitHub-Login: zbskii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The following installation isos all dropped into the grub prompt on boot.

### Steps To Reproduce
Steps to reproduce the behavior:
dd any of the following on to a usb stick:
nixos-gnome-21.05.4044.e74894146a4-x86_64-linux.iso
nixos-minimal-21.05.4044.e74894146a4-x86_64-linux.iso
nixos-minimal-21.05.4048.430e190b64d-x86_64-linux.iso
nixos-minimal-new-kernel-21.05.4049.33c866c82bb-x86_64-linux.iso

### Expected behavior
Grub boots as normal and shows a grub menu to boot into the installer 

### Additional context
This was reproducible with all isos I downloaded. I'm on a framework laptop. I was able to boot by setting:
set root=(hd0,gpt2)
set prefix=(hd0,gpt2)/boot/grub
configfile (hd0,gpt2)/boot/grub/loopback.cfg


```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146041
