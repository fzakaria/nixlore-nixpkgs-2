From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [21.05] Revert "php/generic: Allow to extend PHP_INI_SCAN_DIR"
Date: Mon, 21 Jun 2021 14:09:09 +0000
Message-ID: <127679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127679
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#125407, which causes issues when PHP is wrapped multiple times, since the same configuration file can end up being loaded multiple times, causing major issues.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/127679
base-commit: 0d85f682c5fb9b6e1319b584d3fc247ed9c8082e
