From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "php/generic: Allow to extend PHP_INI_SCAN_DIR"
Date: Mon, 21 Jun 2021 14:06:48 +0000
Message-ID: <127677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127677
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#125405, which causes issues when PHP is wrapped multiple times, since the same configuration file can end up being loaded multiple times, causing major issues.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/127677
base-commit: 14afd6e5f98a105ba9c5ce66186564d908c56ee1
