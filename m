From: "AshtonKem" <AshtonKem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: /dev/serial/by-id missing
Date: Sun, 26 Mar 2023 14:50:12 +0000
Message-ID: <223258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223258
X-GitHub-Login: AshtonKem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The symlinks in /dev/serial/by-id are missing, which makes using USB devices sensitive to the order that they were inserted.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Insert USB serial device

### Expected behavior
A symlink to /dev/serial/by-id, which allows for stable access to the same device regardless of insertion order.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
I'm using a USB Zigbee coordinator, which is currently only mounted at /dev/ttyUSB0.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[root@r420:/home/ashton]# nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.85, NixOS, 22.05 (Quokka), 22.05.4690.08741686397`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223258
