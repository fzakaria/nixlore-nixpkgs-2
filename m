From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "cglm: install correct include/lib dir in pkg-config"
Date: Fri, 16 Sep 2022 14:54:51 +0000
Message-ID: <191506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191506
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#190982

https://github.com/NixOS/nixpkgs/commit/3bf5a3cecfe22d1a26662edad3e235a7cb2550e2 is already on staging, so this fix will conflict with those changes. It's better to fix things on staging.

I'm currently looking into just fixing this upstream (in cglm).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/191506
base-commit: 088fe6e97882af22c9a13a6137468e378dded0c8
