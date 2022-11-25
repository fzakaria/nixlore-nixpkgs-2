From: "ettom" <ettom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: snapserver module fails after nixos-upgrade
Date: Fri, 25 Nov 2022 16:24:44 +0000
Message-ID: <202875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202875
X-GitHub-Login: ettom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After each automatic update, `snapserver.service` fails to start and reports the following:
```
Exception: no such user "snapserver"
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable the `services.snapserver` module
2. Wait (?) for an automatic update to run
3. Observe failure in service log

### Expected behavior
The service doesn't fail.

### Notify maintainers

@tobim

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.79, NixOS, 22.05 (Quokka), 22.05.4328.68ba2f40991`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"home-manager-21.11.tar.gz, nixos-22.05, nixos-hardware, nixos-unstable, sops-nix"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202875
