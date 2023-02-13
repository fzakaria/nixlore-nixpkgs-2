From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "cppcheck: 2.9.3 -> 2.10"
Date: Mon, 13 Feb 2023 04:53:32 +0000
Message-ID: <216118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216118
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#213842

Upgrade to 2.10 breaks a few packages and creates the following issue https://github.com/NixOS/nixpkgs/issues/215462

---
GitHub: https://github.com/NixOS/nixpkgs/pull/216118
base-commit: 8d82fae878f313e1e4cd7818743383d6c49322d0
