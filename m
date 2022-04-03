From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitit module: repair or drop
Date: Sun, 03 Apr 2022 12:42:34 +0000
Message-ID: <167034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167034
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is essentially a repost of [this discourse topic](https://discourse.nixos.org/t/gitit-module-keep-or-ditch/3921): We have a NixOS module for gitit in nixpkgs which [was deactivated](https://github.com/nixos/nixpkgs/commit/122d5e497e6d) due to its impact on evaluation performance. It continued to be shipped, so that one could include it manually, but it has bitrotted since then. One thing I noticed is that it makes an incorrect assumption where gitit's data files would be located, but there may be more issues.

It would be great if we could either find someone willing to fix the module up or drop it altogether.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167034
