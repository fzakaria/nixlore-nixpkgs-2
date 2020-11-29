From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dolphin KIO Fish doesn't work anymore
Date: Sun, 29 Nov 2020 23:00:45 +0000
Message-ID: <105410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105410
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
KIO Fish (SSH througth KDE's file navigator) doesn't work anymore in Dolphin

**To Reproduce**
Steps to reproduce the behavior:
1. start `dolphin` (in `xterm` if you want to see logs [do not use `konsole`, Dolphin seems broken when starting from it])
    it will display this error in logs but doesn't seems to have any impact
    > kf.kio.core: We got some errors while running testparm "ERROR: lock directory /var/lock/samba does not exist\n\nERROR: state directory /var/lib/samba does not exist\n\nERROR: cache directory /var/cache/samba does not exist\n\nERROR: pid directory /var/run/samba does not exist"
1. connect to an SSH server by typing in the path / address bar `fish://user@hostname-or-ip-address`
    logs will display this error
    > kf.kio.core: couldn't create slave: "klauncher a indiqué : Impossible de trouver le module externe kf5/kio/fish.\n"
    > kf.kio.core: couldn't create slave: "klauncher a indiqué : Impossible de trouver le module externe kf5/kio/fish.\n"

**Expected behavior**
KIO Fish should work like before

**Screenshots**
![image](https://user-images.githubusercontent.com/6325757/100555729-cc134000-329d-11eb-9d7d-ed45b66184a1.png)

**Additional context**
I'm using KDE in french, the error will be a bit different

**Notify maintainers**

it should be @ttuegel according to this

https://github.com/NixOS/nixpkgs/blob/e23f098b6946c3eae45e66d16746a65903fc3d74/pkgs/applications/kde/dolphin.nix#L15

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
I don't know how i should fill this last section

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105410
