From: "Hentioe" <Hentioe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tdesktop 2.8.11 has some bugs in KDE
Date: Thu, 22 Jul 2021 04:50:44 +0000
Message-ID: <131022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131022
X-GitHub-Login: Hentioe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The window shadow of tdesktop `2.8.11` overflows and appears as a blur effect.   
The same phenomenon exists in the right-click menu.

**To Reproduce**

Steps to reproduce the behavior:
1. Use KDE as DE
2. Use Brezze or kvantum as application style
3. Install tdesktop 2.8.11

**Expected behavior**

The window border is displayed normally, including shadow and blur effects.

**Screenshots**

![image](https://user-images.githubusercontent.com/13946976/126592191-86291f28-bee0-403e-9074-fd291a17beec.png)
![image](https://user-images.githubusercontent.com/13946976/126590819-489438c5-1ff5-4e05-91e9-ea252096850d.png)

**Additional context**

In the previous version, this problem did not occur.  
Please pay attention to the right and bottom borders of the window in the first screenshot, and around the right-click menu in the second screenshot.


**Notify maintainers**

@primeos @abbradar

**Metadata**

Output of `nix-shell -p nix-info --run "nix-info -m"` command":
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.51, NixOS, 21.11pre303315.16105403bdd (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.14`
 - channels(root): `"nixos-21.11pre303315.16105403bdd"`
 - channels(hentioe): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:

```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- tdesktop
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/131022
