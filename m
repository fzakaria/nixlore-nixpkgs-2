From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libcbor: 0.10.0 -> unstable-2023-01-29
Date: Sun, 29 Jan 2023 01:37:30 +0000
Message-ID: <213267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213267
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libcbor: 0.10.0 -> unstable-2023-01-29

* Fix dynamic tests.
  - But not static because it depends on `pkgsStatic.cmocka` which is broken:
    - https://github.com/NixOS/nixpkgs/issues/213623
  - Enables building Musl ecosystem for Erlang, Elixir and it's downstream projects. (And likely some others too.)
    - Was able to build my Erlang/Elixir applications in Musl with this PR.

---

This PR is ready to be reviewed/merged.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/213267
base-commit: 106af1cb72e38d0ea21a3e60dee36fa2cb1288f1
