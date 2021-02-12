From: "jdupak" <jdupak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rofi-calc is broken (edit: how to install rofi-calc)
Date: Fri, 12 Feb 2021 20:28:50 +0000
Message-ID: <112938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112938
X-GitHub-Login: jdupak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Package rofi-calc does not add calc ability to rofi. Seem like it does not modify rofi. See screenshot for details.

I am still not entirely sure, how plugins are supposed to work in nix, so I was not able to debug deeper.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-env -iA nixpkgs.rofi nixpkgs.rofi-calc`
2. `rofi -show calc -modi calc -no-show-match -no-sort`

**Expected behavior**
Rofi opens with calculator.

**Screenshots**
![image](https://user-images.githubusercontent.com/22683640/107819148-f93d9d80-6d78-11eb-9386-11ee2df936b2.png)

**Notify maintainers**
@luc65r
@albakham

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.89-1-MANJARO, Manjaro Linux, noversion`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(viper): `"home-manager, nixpkgs-21.03pre259350.2ae527c50e0"`
 - nixpkgs: `/home/viper/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/112938
