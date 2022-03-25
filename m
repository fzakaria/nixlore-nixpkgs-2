From: "dsyer" <dsyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] jbang: 0.82.1 -> 0.92.2
Date: Fri, 25 Mar 2022 10:19:29 +0000
Message-ID: <165751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165751
X-GitHub-Login: dsyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basic defensive coding. There is no `tmp` directory in recent releases, so this
anticipated that change, and makes it easier to write an override.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/165751
base-commit: c65d0615019209f72feb2d81b77a0d0c5a3f0f1a
