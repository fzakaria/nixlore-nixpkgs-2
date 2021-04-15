From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-shell isn't working as expected on Xorg
Date: Thu, 15 Apr 2021 06:05:05 +0000
Message-ID: <119514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119514
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BUG 
Many apps do not respect certain settings such as the center window setting in gnome tweaks especially gnome-extension (specifically on Xorg)

Steps to reproduce the behavior:
1. Switch to Gnome-on-Xorg
2. Have two monitors plugged in
3. Open Extensions

Expected behavior
The windows are supposed to respect the setting "center new windows" but many do not and extensions opens with the taskbar out of reach and inaccessible 

![Screenshot from 2021-04-15 01-01-09](https://user-images.githubusercontent.com/82356436/114821393-1d702780-9d86-11eb-844d-1fc9012a8b13.png)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119514
