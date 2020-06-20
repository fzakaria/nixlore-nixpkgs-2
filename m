From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [20.03] backport: nixos/btrfs autoScrub: don't fail when scrub finishes successfully
Date: Sat, 20 Jun 2020 11:32:18 +0000
Message-ID: <91162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91162
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 55d16d533446a815c5d266b72ff84bc97300fddc)

I tested that a scrub can finish successfully and be cancelled successfully.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91162
base-commit: a4a203e995ad85b1ac662d6926bbb6b40422a899
