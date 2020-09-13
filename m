From: "lypanov" <lypanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tilix / aarch64
Date: Sun, 13 Sep 2020 12:39:46 +0000
Message-ID: <97905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97905
X-GitHub-Login: lypanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Unable to install tilix on aarch64 due to missing LDC from binary cache.

**To Reproduce**
Steps to reproduce the behavior:
1. Add tilix to package list.
2. Run switch.

**Expected behavior**
Expected tilix to install from binaries.

**Additional context**
Tilix depends on dlang. dlang provides DMD, GDC, and LDC compilers. Only LDC appears to be present in NixOS. LDC not present in the binary cache. LDC builds but fails to check on aarch64 locally.

Tilix itself runs fine under archlinux on the same aarch64 machine.

Very much welcome any pointers as I'd like / I'm able to help. I'd prefer not to dive in too deep without first understanding in which direction the maintainers would like to go however.

**Notify maintainers**
Unsure who to ping here sorry.

**Metadata**
 - system: `"aarch64-linux"`
 - host os: `Linux 4.14.83-17437689`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.6`
 - channels(nix-on-droid): `"nix-on-droid-20.03, nixpkgs-20.03.2913.4bd1938e03e"`
 - nixpkgs: `/data/data/com.termux.nix/files/home/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97905
