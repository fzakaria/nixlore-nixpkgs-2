From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "qt5, libsForQt5: 5.12 -> 5.14 on darwin"
Date: Mon, 08 Aug 2022 00:06:09 +0000
Message-ID: <185616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185616
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#168524

The original change came without any testing on the target platform and caused a regression.

Fixes: #185615

---
GitHub: https://github.com/NixOS/nixpkgs/pull/185616
base-commit: 901978e1fd43753d56299a3b4f549b66ea77a744
