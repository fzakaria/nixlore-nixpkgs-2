From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "invidious: unstable-2023-06-06 -> unstable-2023-07-05"
Date: Wed, 09 Aug 2023 19:57:47 +0000
Message-ID: <248186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248186
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#243077

The hash wasn't updated in that PR, so everybody was still running the old version. Discovered by @miangraham here: https://github.com/NixOS/nixpkgs/pull/246447#issuecomment-1672049355

---
GitHub: https://github.com/NixOS/nixpkgs/pull/248186
base-commit: d4d39f1d76691b4a14000211d05c290587a06cc3
