From: "wizardwatch" <wizardwatch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: npm package mozjpeg can not be built when installed via npm
Date: Fri, 21 May 2021 13:00:48 +0000
Message-ID: <123897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123897
X-GitHub-Login: wizardwatch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The bug occurs when attempting to use gatsby. When installing the example projects the package attempts to compile it's self and fails due to libtool not being used even when installed. 

**To Reproduce**
Steps to reproduce the behavior:
1. Install gatsby-cli, npm, nodejs, autoconf, automake, libtool or libtool_1_5, autogen, autobuild, coreutils-full, pkgconfig, nasm, libpng, dpkg, gettext, intltool (the packages coreutils-full and later were recommend troubleshooting steps upstream)
2. run gatsby new my-blog https://github.com/cobidev/gatsby-simplefolio 


**Expected behavior**
Build succeeds

**Screenshots**
![085312-2021-05-21](https://user-images.githubusercontent.com/48140117/119140361-0de19f80-ba12-11eb-9e13-0f162ffa712f.png)


**Additional context**
Installing mozjpeg from nix is not a valid workaround, the gatsby project still will not pull it in and will still attempt to build mozjpeg. 

**Notify maintainers**
It doesn't seem like there are any maintainers to notify.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.37, NixOS, 21.05pre290427.673aea9f84c (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210503_6d2553a`
 - channels(wyatt): `"nixos-21.05pre281538.9e377a6ce42"`
 - channels(root): `"nixos-21.05pre290427.673aea9f84c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123897
