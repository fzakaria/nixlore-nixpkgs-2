From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "neard: fix build"
Date: Sun, 05 Dec 2021 02:07:22 +0000
Message-ID: <148658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148658
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It breaks at runtime since it still depends on PyGTK.

https://github.com/NixOS/nixpkgs/pull/148193 is the proper fix.

Reverts NixOS/nixpkgs#147756

---
GitHub: https://github.com/NixOS/nixpkgs/pull/148658
base-commit: 0c008f9c0d081036e7237983c1cd91a539fd2ead
