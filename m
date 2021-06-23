From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grub: error: symbol grub_calloc not found (after upgrade to 21.05)
Date: Wed, 23 Jun 2021 15:13:06 +0000
Message-ID: <127925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127925
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Upgrade to 21.05 renders non-UEFI system unbootable: `grub error: symbol grub_calloc not found`

**To Reproduce**
Steps to reproduce the behavior:
1. update to 21.05 on a legacy BIOS machine (i.e. no UEFI)
2. observe you cannot boot anymore: `grub error`: `error: symbol grub_calloc not found`

**Expected behavior**

System boots after upgrade.

**Screenshots**

(screenshot not my own, but identical): https://i.stack.imgur.com/Y4dXN.jpg

**Additional context**

Could it be an issue with the specific `grub-2.06-rc1` version?

**Notify maintainers**

**Metadata**
(after reverting back to `20.09` and being able to boot again:)
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.122, NixOS, 20.09.4346.d6a5be86b6a (Nightingale)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(root): `"nixos-20.09.4346.d6a5be86b6a, nixos-unstable-21.11pre297098.7e567a3d092"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127925
