From: "vegaelle" <vegaelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma5 has several display problems
Date: Sun, 14 Jun 2020 14:31:43 +0000
Message-ID: <90353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90353
X-GitHub-Login: vegaelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
On a fresh nixos install, or on an upgrade from 19.09, Plasma doesn’t display most icons anymore, for example in the main menu, or in dolphin. The cursor theme doesn’t seem to be applied everywhere (for example, when the cursor is on the desktop, it shows as a default xorg cursor instead of using the Breeze theme). 

**To Reproduce**
Steps to reproduce the behavior:
1. Install NixOS with Plasma support (`services.xserver.desktopManager.plasma5.enable = true;`)
2. Launch Plasma (either with SDDM or `startx`)

**Expected behavior**
Plasma should show icons, and Konsole should be usable (ie. with at least a monospace font)

**Screenshots**

![Screenshot_20200614_162201](https://user-images.githubusercontent.com/5214490/84596050-a6af8880-ae5b-11ea-880b-cd029541fee7.png)


**Additional context**
Changing the icon theme sometimes bring back a few icons, but only temporarily.

**Notify maintainers**
I’m not sure who to mention

**Metadata**
```yaml
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.45, NixOS, 20.03.2141.8b071be7512 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"home-manager-20.03, nixos-20.03.2141.8b071be7512, nixos-hardware, unstable-20.09pre228622.029a5de0839"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90353
