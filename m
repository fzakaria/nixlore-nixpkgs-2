From: "lunalunaa" <lunalunaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE applications icon missing and theme broken
Date: Fri, 06 Nov 2020 12:58:13 +0000
Message-ID: <103016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103016
X-GitHub-Login: lunalunaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
See the screenshot. systemsettings5 and dolphin are mainly affected. Other non-KDE applications does not seem to be affected much.

**To Reproduce**
Open these apps.

EDIT: also having `programs.qt5ct.enable = true` in `configuration.nix`

**Expected behavior**
Icons are showing and themes are consistent

**Screenshots**
![image](https://user-images.githubusercontent.com/26627218/98368197-ea589800-2071-11eb-9928-d451c92d7831.png)
![image](https://user-images.githubusercontent.com/26627218/98368231-f9d7e100-2071-11eb-9541-1d13f6b357e2.png)
![image](https://user-images.githubusercontent.com/26627218/98368262-052b0c80-2072-11eb-8a5b-0081c5308ac6.png)

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.73, NixOS, 21.03pre250162.34ad166a830 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.8`
 - channels(root): `"nixos, nixos-unstable"`
 - channels(mono): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103016
