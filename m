From: "drishal" <drishal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installation Iso dropping into grub prompt on boot
Date: Mon, 17 May 2021 15:22:48 +0000
Message-ID: <123376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123376
X-GitHub-Login: drishal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


![nixbug](https://user-images.githubusercontent.com/32875739/118515470-0d67b100-b753-11eb-9323-233a23bb7c41.jpg)
**Describe the bug**
On using the newer 21.05pre isos on my thinkpad P14s, it lands on the GRUB rescue  prompt. However the 20.09 iso boots perfectly fine (but can't use the GUI as kernel and mesa are a bit too old for the  hardware).  however the same USB drive with 21.05 works completely fine on the other Dell Vostro I have
Seems something wrong with the way Grub is implemented in the newer versions?  
Edit: Add an image, slightly blurry, my apologies

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123376
