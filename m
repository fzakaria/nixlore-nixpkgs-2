From: "m5x" <m5x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: how to configure kernel module load priority to prioritize driver from dddvb package
Date: Mon, 30 Jan 2023 22:02:19 +0000
Message-ID: <213658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213658
X-GitHub-Login: m5x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

I keep failing to find a way to use `ddbridge` driver from `dddvb` package in NixOS. Kernel always loads integrated version instead of the one provided by `dddvb` package and stored in `extra` modules directory. On standard Linux systems the solution would be to add file to `/etc/depmod.d` containing something like `override ddbridge * extra` but I found no documentation nor clues on how to achieve the same effect on NixOS.

## Proposal

Add description how to override kernel modules load priority to NixOS kernel documentation or add description to `dddvb` package what to do to make sure its version of the `ddbridge` module gets loaded instead of the one distributed with the kernel.

@mweinelt  Any ideas please? Thank you very much.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213658
