From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: onionshare-gui: Missing Application Icon and QR Code Issue
Date: Thu, 27 Jul 2023 11:27:42 +0000
Message-ID: <245721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245721
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Upon installing the onionshare-gui package from nixpkgs, two significant issues arise: first, there is no application icon available, making access limited to the console only. Second, the QR code feature encounters problems and does not function as expected (**```TypeError: Image.__init__() got an unexpected keyword argument 'qrcode_modules'```**)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install the onionshare-gui package from nixpkgs.
2. Attempt to search for it in the application menu.

### Expected behavior
My expectation is that the onionshare-gui package should appear in the application menu, and the QR code feature should function correctly as intended.

### Notify maintainers
@lourkeur

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - host os: `Linux 6.4.4, NixOS, 23.11 (Tapir), 23.11pre507322.b12803b6d90`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos"`
 - channels(user): `"home-manager-23.05.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245721
