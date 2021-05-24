From: "cidkidnix" <cidkidnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS: nixos-rebuild fails with memory allocation for gzip -d
Date: Mon, 24 May 2021 00:44:45 +0000
Message-ID: <124215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124215
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
nixos-rebuild fails with `install-info: Cannot allocate memory for gzip -d`
This should not be an actual OOM error since my system has 32GB of ram and was using around 4GB at the time of trying to switch

**To Reproduce**
Steps to reproduce the behavior:
1. Update to the latest nixos-unstable from the nixpkgs github (if you're on flakes)
2. Change configuration and attempt to rebuild

**Expected behavior**
A clear and concise description of what you expected to happen.
For the system to rebuild and properly switch

**Metadata**

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.16-zen1, NixOS, 21.05+patch-01ba471 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210503_6d2553a`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/124215
