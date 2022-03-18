From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] nixos/testing: restrict arguments to makeTest
Date: Fri, 18 Mar 2022 00:31:55 +0000
Message-ID: <164660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164660
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disallow passing arbitrary arguments to `makeTest` since they are not used; this can help catch mistakes.

Then fix those mistakes, as well as some unrelated errors and warnings.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/164660
base-commit: cf7556eea5a1477c87dbb4caf90cb896ec4d6ee8
