From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "pkgs.formats.toml: fix TOML semantics by upgrading tomlkit"
Date: Thu, 27 Jul 2023 16:56:28 +0000
Message-ID: <245763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245763
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#245440

Caused too many rebuilds, broke pylint and by extension all nixos tests, and as such created a channel blocker.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/245763
base-commit: 6774f3fc04adfd6245a84f02cd0c7ed1af02c89b
