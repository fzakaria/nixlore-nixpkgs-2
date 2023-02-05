From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python311Packages.fastapi: mark broken for python 3.11
Date: Sun, 05 Feb 2023 15:06:25 +0000
Message-ID: <214766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214766
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python311Packages.fastapi: mark broken for python 3.11

* `methodobject.h:59: PyCFunction_GET_FLAGS: Assertion `PyCFunction_Check(func)' failed.`
  Full Logs: https://termbin.com/4dh0

#213025

ping @NickCao

---
GitHub: https://github.com/NixOS/nixpkgs/pull/214766
base-commit: 977c06339c40c917e31478e91eece8195cf59b4b
