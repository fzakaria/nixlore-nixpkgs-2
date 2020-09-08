From: "Poetastrophe" <Poetastrophe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Programmer dvorak does not have alt-layer in gnome
Date: Tue, 08 Sep 2020 12:53:52 +0000
Message-ID: <97447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97447
X-GitHub-Login: Poetastrophe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I have to declaratively set programmer dvorak and gnome in configuration.nix, but holding down the right alt key and pressing a button, does not produce what is promised by the layout.

**To Reproduce**
Steps to reproduce the behavior:
0. Set your configuration options like so in configuration.nix

```
  services.xserver.enable = true;
  services.xserver.layout = "us";
  services.xserver.xkbOptions = "caps:escape";
  services.xserver.xkbVariant = "dvp";

  services.xserver.desktopManager.gnome3.enable = true;
  services.xserver.displayManager.gdm.enable = true;

```
1. Open your computer with gnome3 environment
2. hold the right alt key and press 'a'

**Expected behavior**
it should produce the letter 'å'

**Screenshots**
This is what my gnome system says I have, yet I cannot make the characters in the right columns.
![image](https://user-images.githubusercontent.com/17691932/92478402-65bcdb00-f1e2-11ea-9754-d9ee879bffd9.png)


**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.42, NixOS, 20.03.1998.93b68c7cc5a (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.5`
 - channels(chris): `"home-manager"`
 - channels(root): `"nixos-20.03.1998.93b68c7cc5a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97447
