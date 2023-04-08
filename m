From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pinentry: fix cross
Date: Sat, 08 Apr 2023 19:08:16 +0000
Message-ID: <225327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225327
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When cross-compiling, pinentry's configury needs extra hints about where to find libassuan and libgpg-error.  Let's provide them.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/225327
base-commit: 584278eface16359dec7839e001b80a7db7347d9
