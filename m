From: "anatol" <anatol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add booster initramfs generator package
Date: Wed, 18 May 2022 00:40:20 +0000
Message-ID: <173437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173437
X-GitHub-Login: anatol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that you started working on a new initramfs generator here https://github.com/NixOS/nixpkgs/commit/d193ef8a57266938b00422144efc04d9dba4d3a9. I wonder if you are interested to look at my project called `booster` https://github.com/anatol/booster

Booster is a small and fast initramfs. It does not require external libraries (it is a static go binary) and generates a minimalistic image (no systemd, no even libc by default). It supports root filesystem encryption, clevis-type binding, remote unlocking, etc...

It is currently packaged at Arch, Void, Alpine Linuxes and tested at Fedora as well.

I am happy to answer your questions about the project.

**Metadata**

* homepage URL: https://github.com/anatol/booster/
* source URL: https://github.com/anatol/booster/
* license: MIT
* platforms: linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173437
