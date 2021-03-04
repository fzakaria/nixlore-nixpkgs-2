From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gtk program about dialog close button has no function
Date: Thu, 04 Mar 2021 18:02:10 +0000
Message-ID: <115111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115111
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When i click the button, nothing happens.

It seem not to affect many programs. Maybe it's even just a common issue of upstream programs.

Reproducible with

- apostrophe (gtk3)
- Tootle (gtk3)
- cobang (gtk3)

Not reproducible with

- GNOME Disks
- gajim
- GIMP
- Gnumeric
- Meld
- Remmina
- System Monitor
- Virtual Machine Manager
- Glade
- xarchiver
- Psensor
- brasero (gtk3)
- xpra

**To Reproduce**
Steps to reproduce the behavior:
1. open a gtk program
2. open about dialog
3. click close button

**Expected behavior**
The about dialogs close button should close the about dialog.

**Screenshots**
![Screenshot from 2021-03-04 18-33-10](https://user-images.githubusercontent.com/91113/110004787-18946e80-7d18-11eb-8621-734b45324c0c.png)

**Additional context**
I'm using the Pantheon desktop.

**Notify maintainers**

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.1, NixOS, 21.05pre273435.0aeba64fb26 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"home-manager-20.09, nixos-21.05pre273435.0aeba64fb26, nixos-hardware, nixos-unstable-21.05pre273435.0aeba64fb26"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115111
