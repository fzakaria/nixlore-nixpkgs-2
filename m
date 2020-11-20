From: "adamlwgriffiths" <adamlwgriffiths@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kicad does not appear in the GNOME 3 application menu
Date: Fri, 20 Nov 2020 12:52:51 +0000
Message-ID: <104381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104381
X-GitHub-Login: adamlwgriffiths
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After installing Kicad, I am unable to locate the application in the gnome menu.

I can see that it's present on the system from bash
![image](https://user-images.githubusercontent.com/1239156/99802038-148a7980-2b8b-11eb-8971-b5483fb2ccb2.png)

But the applications menu knows nothing about "kicad" (should be between I and M apps)
![image](https://user-images.githubusercontent.com/1239156/99802370-b4480780-2b8b-11eb-9d2a-0d832d09f191.png)

Nor any "k*" type name when searched for
![image](https://user-images.githubusercontent.com/1239156/99802085-2c61fd80-2b8b-11eb-92c2-8300e103018f.png)

**To Reproduce**
Steps to reproduce the behavior:
1. Add "kicad" to list of applications in home-manager
2. `home-manager switch`
3. alt+f2 > restart or logoff/on

**Expected behavior**
Kicad to have an application icon

**Notify maintainers**

@evils @kiwi @berce

**Metadata**
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.72, NixOS, 20.09.1500.edb26126d98 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"home-manager-20.09, nixos-20.09.1500.edb26126d98, unstable-21.03pre249162.1dc37370c48"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: kicad
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104381
