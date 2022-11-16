From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] remove dead `make-symlinks` builder
Date: Wed, 16 Nov 2022 10:23:18 +0000
Message-ID: <201472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201472
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduced in 5808ac7148850a79d9ff59e37368bdd13f187adf, never used again after b06335a835ac8b7bc40c77e0089e8e8556bac3cc.

Doesn't seem very useful now with `symlinkJoin`, `buildEnv` etc.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/201472
base-commit: 37b95c8d49f573384a8bd7d93e37e26bee319899
