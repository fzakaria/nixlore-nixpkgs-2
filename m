From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libptytty: fix cross compilation, musl (dynamic), static
Date: Mon, 06 Feb 2023 12:51:22 +0000
Message-ID: <214929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214929
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libptytty
* Fix cross compilation, musl (dynamic), static
* Marks broken Musl Static.

Note:
* This PR is targets staging because `libuv` is broken at master but fixed at staging.
* This is an inner dependency of terminal `rxvt-unicode`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/214929
base-commit: 5780c84a93d46ab780da879ac8b9c5ab1ada98fd
