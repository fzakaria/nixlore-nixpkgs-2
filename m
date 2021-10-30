From: "peat-psuwit" <peat-psuwit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] profiles/all-hardware.nix: add reset-raspberry for USB on RPi 4
Date: Sat, 30 Oct 2021 19:41:23 +0000
Message-ID: <143885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143885
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed for USB to work on RPi 4. Kernel's defconfig demoted the module from built-in to module in 5.14. See [1].

Fixes #143884 

[1] https://lore.kernel.org/linux-arm-kernel/ab43364b-55cc-08e6-a647-6e50a1743f03@gmail.com/

---
GitHub: https://github.com/NixOS/nixpkgs/pull/143885
base-commit: e29d818477aa67a4def398e2b510437ecfbd4704
