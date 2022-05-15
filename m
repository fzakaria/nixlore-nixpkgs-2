From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pantheon: bluetooth disabled after resume from suspend
Date: Sun, 15 May 2022 19:45:24 +0000
Message-ID: <173189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173189
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When i start the computer, bluetooth is enabled as expected. But when i suspend and resume, bluetooth is disabled.

I remember there was an issue that bluetooth is _enabled_ after resuming for a long time, even on elementary OS (https://github.com/elementary/switchboard-plug-bluetooth/issues/174).

This issue is to document and debug further. Maybe it's fixed with the latest release.

Do you encounter this issue as well?

### Steps To Reproduce
Steps to reproduce the behavior:
1. use Pantheon desktop
2. suspend
3. resume
4. check if bluetooth is enabled

### Expected behavior
Bluetooth should stay enabled unless i manually disable it.

### Screenshots

![Screenshot from 2022-05-15 21-43-15](https://user-images.githubusercontent.com/91113/168491057-f51e4570-b8d5-41c5-9498-35157453975f.png)

### Additional context

Adapter: [Logilink Bluetooth V4.0 Class 1 USB (BT0037)](https://www.2direct.de/notebook-computer/bluetooth/2520/bluetooth-4.0-adapter-usb-2.0-micro-class-1)

```
[root@gaming:~]# lsusb |grep Bluetooth
Bus 001 Device 003: ID 0a12:0001 Cambridge Silicon Radio, Ltd Bluetooth Dongle (HCI mode)
```

https://github.com/search?q=org%3Aelementary+bluetooth&type=issues

https://github.com/elementary/wingpanel-indicator-bluetooth/issues

https://github.com/elementary/wingpanel-indicator-bluetooth/pull/143

Upstream issue: https://github.com/elementary/wingpanel-indicator-bluetooth/issues/7

### Notify maintainers
@NixOS/pantheon 

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.36, NixOS, 22.05 (Quokka), 22.05pre375061.c777cdf5c56`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - channels(root): `"home-manager-21.11.tar.gz, nixos, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173189
