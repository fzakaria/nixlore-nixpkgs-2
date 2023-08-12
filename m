From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] treewide: cleanup `sourceRoot` and `setSourceRoot` usage
Date: Sat, 12 Aug 2023 08:39:13 +0000
Message-ID: <248683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248683
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finishing touches after #245388, #247977, and #248528 (at least for now). This one is kind of a mass-rebuild, though.

This replaces `setSourceRoot = "sourceRoot=$PWD"` with just `sourceRoot = "."`, removes unneeded dots and slashes from all of them, and fixes any leftover references to "source" instead of `src.name`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/248683
base-commit: 27b49fcb6d9e7250de9a42882507aaa4e5295a2b
