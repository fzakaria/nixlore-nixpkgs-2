From: "rgbmew" <rgbmew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pantheon wingpanel volume control widget not displaying volume information correctly & pausing media
Date: Wed, 31 May 2023 02:49:04 +0000
Message-ID: <235105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235105
X-GitHub-Login: rgbmew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When changing the system volume via the keyboard, or by scrolling on the volume icon, the notification that pops up fails to display the volume level, and will not disappear. It will only display and disappear correctly after you change the volume two or more times.

When changing the system volume, there is also a chance that it will pause the currently playing media.

On a typical Elementary OS 7 install, neither of these happen, and the volume notification displays everything correctly the first time.



### Steps To Reproduce
Steps to reproduce the behavior:
1. Log into Pantheon session
2. Change the system volume

The media pausing seems to be semi random? It's very inconsistent, and happens the most when changing the volume multiple times with the mouse, as shown in the second video below.



### Screenshots
Chaning the system volume via keyboard:

https://github.com/NixOS/nixpkgs/assets/42557645/33fe2de3-cbb3-43d0-bc2d-03336a334249




Media pausing randomly (my hands are entirely off the keyboard):


https://github.com/NixOS/nixpkgs/assets/42557645/8f79d225-7ba7-4e6b-8517-f979043f624b






I have tried this both on my current computer, a desktop with an RX 6700, and a ThinkPad T420, both on Unstable. Both of them behaved the same way. However, an actual Elementary OS install did not behave this way.



### Notify maintainers

@NixOS/pantheon




### Metadata

[catherine@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.30, NixOS, 23.11 (Tapir), 23.11pre489246.4e37b4e55b6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - channels(catherine): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235105
