From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Scroll to switch desktop doesn't work anymoe on Plasma
Date: Sun, 29 Nov 2020 23:21:44 +0000
Message-ID: <105412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105412
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Scroll to switch desktop doesn't work anymore on Plasma

**To Reproduce**
Steps to reproduce the behavior:
1. Set multiple virtual desktop
    1. Open KDE's settings
    1. Go in workspace > workspace behavior > virtual desktop tab
    1. Set multiple virtual desktop
    1. Apply settings
1. Set Scrolling behavior
    1. Right click on the plasma desktop
    1. Configure the desktop
    1. Go to the tab to configure the mouse's actions
    1. Set scroll to change desktop
    1. Apply settings
1. Try to scroll

**Expected behavior**
With good settings, scrolling on desktop should change desktop (like before in NixOS 20.03)

**Screenshots**
![image](https://user-images.githubusercontent.com/6325757/100556276-8193c280-32a1-11eb-8685-876cbcc1e5de.png)
![image](https://user-images.githubusercontent.com/6325757/100555976-5314e800-329f-11eb-92c5-cfd72dacd92f.png)
![image](https://user-images.githubusercontent.com/6325757/100555986-61fb9a80-329f-11eb-8ad2-254b142fa87b.png)

**Notify maintainers**
It should be @ttuegel or @nyanloutre according to this:
https://github.com/NixOS/nixpkgs/blob/fdca20391ce37ee54a618094c8f9dded88c85f9e/pkgs/desktops/plasma-5/default.nix#L89

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.80, NixOS, 20.09.1500.edb26126d98 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(pinage404): `"home-manager-20.09, nixos-20.09.2101.2335e7354f8, nixos-unstable-21.03pre254279.6f0c00907bb"`
 - channels(root): `"nixos-20.09.1500.edb26126d98"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105412
