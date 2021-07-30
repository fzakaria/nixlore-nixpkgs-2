From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: make-initrd: uImage generation is broken
Date: Fri, 30 Jul 2021 11:11:34 +0000
Message-ID: <132059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132059
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Describe the bug

NixOS uImage generation seems broken (last related changes in 14fbf575ecd47451dc1b2b3122f56ce8ac670030).
Refer to https://github.com/NixOS/nixpkgs/pull/97145#pullrequestreview-718917348 for details.

To reproduce: build `config.system.build.initialRamdisk` for a system specyfing a `uImage` kernel target. 

#### Notify
@lheckemann @xaverdh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132059
