From: "0y2k" <0y2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: uim
Date: Fri, 15 Sep 2023 11:46:10 +0000
Message-ID: <255277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255277
X-GitHub-Login: 0y2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build uim

### Build log
```
qtPreHook
Error: wrapQtAppsHook is not used, and dontWrapQtApps is not set.
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.128, NixOS, 23.11 (Tapir), 23.11pre520855.3e52e76b70d5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255277
