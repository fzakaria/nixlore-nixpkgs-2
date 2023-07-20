From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zfs: udevadm[2006]: systemd-udev-settle.service is deprecated. Please fix `zfs-import-${pool}.service` not to pull it in.
Date: Thu, 20 Jul 2023 20:02:13 +0000
Message-ID: <244562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244562
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
systemd/udevadm complains about `zfs-import-*` services using deprecated features. In journalctl you can see the message from the title being emitted during an early boot.

Nothing is broken quite yet, but it may break sooner or later if left untreated. And filesystems are sirious stuff™, so we better stay on top of it.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set up ZFS using NixOS modules, and boot
2. Check journalctl.

### Expected behavior

Using ZFS does not result in deprecation warnings in journal

### Notify maintainers

:shrug:

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.33, NixOS, 23.11 (Tapir), 23.11.20230614.ba1a6ec`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `""`
 - channels(nagisa): `""`
 - nixpkgs: `/run/current-system/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244562
