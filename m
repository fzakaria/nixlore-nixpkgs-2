From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: wio (fork)
Date: Sun, 24 Sep 2023 02:25:45 +0000
Message-ID: <257000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257000
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Wayland compositor similar to Plan 9's rio (mirror).
Note that the upstream for this software was [removed previously](https://github.com/NixOS/nixpkgs/pull/228632) due to being unmaintained and depending on an outdated wlroots. I am proposing that this fork of that software is added to pkgs and the entry for the original in aliases.nix is amended to point to the fork. Note also that the only changes made from the original wio derivation to build the software (other then changing `src`) is the addition of `preConfigure = ''sed -i "16 a '-Wno-maybe-uninitialized'," meson.build'';`. I am pinging @AndersonTorres because they where the maintainer of the deprecated software that this addition will posthumously replace.

**Metadata**

* homepage URL: https://github.com/Rubo3/wio
* source URL: https://github.com/Rubo3/wio
* license: BSD 3-Clause
* platforms: linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/257000
