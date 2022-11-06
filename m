From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-boot tests failing on aarch64-linux on Hydra
Date: Sun, 06 Nov 2022 11:59:01 +0000
Message-ID: <199843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199843
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

https://hydra.nixos.org/eval/1784776?filter=nixos.tests.allDrivers.systemd&compare=1784655&full=1#tabs-still-succeed shows all systemd-boot and systemd-initrd tests (which happen to use systemd-boot) are failing, but only on aarch64-linux.

Last success ~July 2022, e.g. https://hydra.nixos.org/build/185283751

### Notify maintainers
@danielfullmer @Enzime

---
GitHub: https://github.com/NixOS/nixpkgs/issues/199843
