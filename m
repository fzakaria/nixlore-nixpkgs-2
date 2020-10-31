From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE Notification center is broken since NixOS 20.09
Date: Sat, 31 Oct 2020 21:55:26 +0000
Message-ID: <102281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102281
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When i open the notification center in KDE, i have an error

When i open logs
```
journalctl -f
```
I have this taht is spammed (always : even when i don't open the notification center)
```
oct. 31 22:49:12 pinage404-nixos xsession[1423]: file:///nix/store/zs43y8qkkd1fq6fpp6qddgj7dkjfvkg5-plasma-workspace-5.18.5/share/plasma/plasmoids/org.kde.plasma.private.systemtray/contents/ui/items/StatusNotifierItem.qml:49: TypeError: Type error
oct. 31 22:49:13 pinage404-nixos xsession[1423]: file:///nix/store/zs43y8qkkd1fq6fpp6qddgj7dkjfvkg5-plasma-workspace-5.18.5/share/plasma/plasmoids/org.kde.plasma.private.systemtray/contents/ui/items/StatusNotifierItem.qml:49: TypeError: Type error
oct. 31 22:49:13 pinage404-nixos xsession[1423]: file:///nix/store/zs43y8qkkd1fq6fpp6qddgj7dkjfvkg5-plasma-workspace-5.18.5/share/plasma/plasmoids/org.kde.plasma.private.systemtray/contents/ui/items/StatusNotifierItem.qml:49: TypeError: Type error
oct. 31 22:49:13 pinage404-nixos xsession[1423]: file:///nix/store/zs43y8qkkd1fq6fpp6qddgj7dkjfvkg5-plasma-workspace-5.18.5/share/plasma/plasmoids/org.kde.plasma.private.systemtray/contents/ui/items/StatusNotifierItem.qml:49: TypeError: Type error
oct. 31 22:49:13 pinage404-nixos xsession[1423]: file:///nix/store/zs43y8qkkd1fq6fpp6qddgj7dkjfvkg5-plasma-workspace-5.18.5/share/plasma/plasmoids/org.kde.plasma.private.systemtray/contents/ui/items/StatusNotifierItem.qml:49: TypeError: Type error
oct. 31 22:49:13 pinage404-nixos xsession[1423]: file:///nix/store/zs43y8qkkd1fq6fpp6qddgj7dkjfvkg5-plasma-workspace-5.18.5/share/plasma/plasmoids/org.kde.plasma.private.systemtray/contents/ui/items/StatusNotifierItem.qml:49: TypeError: Type error
oct. 31 22:49:13 pinage404-nixos xsession[1423]: file:///nix/store/zs43y8qkkd1fq6fpp6qddgj7dkjfvkg5-plasma-workspace-5.18.5/share/plasma/plasmoids/org.kde.plasma.private.systemtray/contents/ui/items/StatusNotifierItem.qml:49: TypeError: Type error
oct. 31 22:49:14 pinage404-nixos xsession[1423]: file:///nix/store/zs43y8qkkd1fq6fpp6qddgj7dkjfvkg5-plasma-workspace-5.18.5/share/plasma/plasmoids/org.kde.plasma.private.systemtray/contents/ui/items/StatusNotifierItem.qml:49: TypeError: Type error
```
**To Reproduce**
Steps to reproduce the behavior:
1. have a working KDE configuration with NixOS 20.03
2. upgrade to NixOS 20.09
3. notification center is broken

**Expected behavior**
KDE's notification center should work

**Screenshots**
```
Erreur du chargement du fichier QML : file:///nix/store/zs43y8qkkd1fq6fpp6qddgj7dkjfvkg5-plasma-workspace-5.18.5/share/plasma/plasmoids/org.kde.plasma.notifications/contents/ui/main.qml:118:34: Type FullRepresentation unavailable
file:///nix/store/zs43y8qkkd1fq6fpp6qddgj7dkjfvkg5-plasma-workspace-5.18.5/share/plasma/plasmoids/org.kde.plasma.notifications/contents/ui/FullRepresentation.qml: Type Globals unavailable
file:///nix/store/zs43y8qkkd1fq6fpp6qddgj7dkjfvkg5-plasma-workspace-5.18.5/share/plasma/plasmoids/org.kde.plasma.notifications/contents/ui/global/Globals.qml:563:5: Notifications.GlobalShortcuts is not a type
```
![image](https://user-images.githubusercontent.com/6325757/97790687-f7393f80-1bca-11eb-975e-9aa7553000ce.png)

**Notify maintainers**

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.72, NixOS, 20.09.1500.edb26126d98 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(pinage404): `"home-manager-20.09, nixos-20.09.1500.edb26126d98, nixos-unstable-21.03pre249162.1dc37370c48"`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/102281
