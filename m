From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Revert "gitea: 1.19.4 -> 1.20.0"
Date: Sat, 22 Jul 2023 14:02:29 +0000
Message-ID: <244840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244840
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#243883

We made the decision in the past to share Gitea and Forgejo codebase, this means that Gitea changes in the module can be breaking for Forgejo and this PR introduced one of them alas, I revert this and will add the package bump commit, because Gitea cannot be downgraded I suppose.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/244840
base-commit: 2db7b837401df50dd66788827aeaadbdb09a3009
