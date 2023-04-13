From: "daef" <daef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: azuredatastudio crash / dependency
Date: Thu, 13 Apr 2023 09:15:26 +0000
Message-ID: <225989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225989
X-GitHub-Login: daef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Trying to save a csv in azuredatastudio crashes the application

### Steps To Reproduce
Steps to reproduce the behavior:
1. connect to a server
2. select 1
3. save as csv

### Expected behavior
An open file dialog shows

### Additional context
I got it running by running a shell with gtk3 and exporting XDG_DATA_DIRS like described here:
https://discourse.nixos.org/t/ms-edge-crash-when-trying-to-load-open-save-dialogs/25621/3

### Notify maintainers

@xavierzwirtz 

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.0, NixOS, 23.05 (Stoat), 23.05.20230310.0c4800d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225989
