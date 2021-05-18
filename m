From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libvirtd: fix ovmf for aarch64
Date: Tue, 18 May 2021 20:50:36 +0000
Message-ID: <123583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123583
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes AAVMF (OVMF for aarch64) for libvirtd aarch64 hosts.

Note: It neither makes AAVMF aarch64 available to x86_64 libvirtd hosts nor OVMF x86_64 available to aarch64 libvirtd hosts. Which likely would require cross-compiling.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123583
base-commit: 4b14908706f62792bebda8e928f776fdb4243dee
