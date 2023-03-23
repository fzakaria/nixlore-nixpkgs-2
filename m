From: "caffeinatedgeneral" <caffeinatedgeneral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bitmap font rendering is broken
Date: Thu, 23 Mar 2023 13:08:26 +0000
Message-ID: <222725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222725
X-GitHub-Login: caffeinatedgeneral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Following the changes to HIDPI, Bitmap font rendering is broken if ```fonts.fontconfig.antialias = true; fonts.fontconfig.hinting.enable = true;``` are added to fix non bitmap fonts rendering.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add ```fonts.fontconfig.antialias = true; fonts.fontconfig.hinting.enable = true;``` to configurations.
2. Open any application with bitmap fonts. 

### Expected behavior
There is a valid setting combination to support bitmap and normal font rendering simultaneously. 

### Screenshots
![image](https://user-images.githubusercontent.com/128708486/227212056-d286787c-0e4d-45c6-9064-4444e6741559.png)
_Left side has antialias and hinting enabled. Right side has settings disabled_

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.7, NixOS, 23.05 (Stoat), 23.05pre466479.19cf008bb18`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(john): `"home-manager"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222725
