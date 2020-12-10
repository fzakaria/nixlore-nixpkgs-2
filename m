From: "water-sucks" <water-sucks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to install KDE global themes
Date: Thu, 10 Dec 2020 21:30:43 +0000
Message-ID: <106602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106602
X-GitHub-Login: water-sucks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

Installing any KDE global theme results in an error with lots of random unintelligible characters, but usually starts with: `Installation of /tmp/uazsso-Lavender-Global.zip failed: Could not install dependency: 'kns://colorschemes.knsrc/api.kde-look.org/1457362`. Installing anything else, like for example, Plasma Themes or Icons, installs perfectly fine.

**To Reproduce**
Steps to reproduce the behavior:
1. ... Open KDE System Settings.
2. ... Click on Global Theme -> Get New Global Themes
3. ... Attempt to install any global theme presented.

**Expected behavior**
A clear and concise description of what you expected to happen.

I expect a theme to be installed and shown in the Global Themes selection for me to apply.

**Screenshots**
If applicable, add screenshots to help explain your problem.

![FailedThemeInstallation-1](https://user-images.githubusercontent.com/68445574/101832023-9ff08e00-3aeb-11eb-87c4-d8cd3293ae74.png)
![FailedThemeInstallation-2](https://user-images.githubusercontent.com/68445574/101832026-a0892480-3aeb-11eb-90fb-c6b6c40f453d.png)

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.81, NixOS, 20.09.2190.78dc359abf8 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"unstable-21.03pre257780.e9158eca70a, nixos-20.09.2190.78dc359abf8"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106602
