From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] poetry2nix: 1.31.0 -> 1.33.0
Date: Fri, 07 Oct 2022 05:14:06 +0000
Message-ID: <194865.patch.aa463a0d1dcc@nixpkgs.nixlore.dev>
In-Reply-To: <194865@nixpkgs.nixlore.dev>
References: <194865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194865/commits/aa463a0d1dcc495202049a16a59c8b70269bdcfe
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/poetry2nix/poetry2nix/default.nix   |    91 +-
 .../tools/poetry2nix/poetry2nix/editable.nix  |     2 +-
 .../poetry2nix/fetch_from_legacy.py           |    15 +-
 .../poetry2nix/poetry2nix/hooks/default.nix   |     1 +
 .../hooks/pyproject-without-special-deps.py   |     1 +
 .../poetry2nix/known-build-systems.json       |    12 +
 .../tools/poetry2nix/poetry2nix/lib.nix       |    15 +-
 .../poetry2nix/poetry2nix/mk-poetry-dep.nix   |    38 +-
 .../poetry2nix/overrides/build-systems.json   | 18545 +++++++++++++++-
 .../poetry2nix/overrides/default.nix          |   196 +-
 .../tools/poetry2nix/poetry2nix/pep425.nix    |     2 +-
 .../poetry2nix/pkgs/poetry/default.nix        |    14 +-
 .../poetry2nix/pkgs/poetry/poetry.lock        |  1279 +-
 .../poetry2nix/pkgs/poetry/pyproject.toml     |   207 +-
 .../poetry2nix/pkgs/poetry/src.json           |     4 +-
 .../poetry2nix/poetry2nix/shell-scripts.nix   |     2 +
 16 files changed, 18607 insertions(+), 1817 deletions(-)
 create mode 100644 pkgs/development/tools/poetry2nix/poetry2nix/known-build-systems.json

[nixlore: this patch is 460942 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/default.nix b/pkgs/development/tools/poetry2nix/poetry2nix/default.nix
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/editable.nix b/pkgs/development/tools/poetry2nix/poetry2nix/editable.nix
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/fetch_from_legacy.py b/pkgs/development/tools/poetry2nix/poetry2nix/fetch_from_legacy.py
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/hooks/default.nix b/pkgs/development/tools/poetry2nix/poetry2nix/hooks/default.nix
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/hooks/pyproject-without-special-deps.py b/pkgs/development/tools/poetry2nix/poetry2nix/hooks/pyproject-without-special-deps.py
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/known-build-systems.json b/pkgs/development/tools/poetry2nix/poetry2nix/known-build-systems.json
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/lib.nix b/pkgs/development/tools/poetry2nix/poetry2nix/lib.nix
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/mk-poetry-dep.nix b/pkgs/development/tools/poetry2nix/poetry2nix/mk-poetry-dep.nix
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/overrides/build-systems.json b/pkgs/development/tools/poetry2nix/poetry2nix/overrides/build-systems.json
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/overrides/default.nix b/pkgs/development/tools/poetry2nix/poetry2nix/overrides/default.nix
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/pep425.nix b/pkgs/development/tools/poetry2nix/poetry2nix/pep425.nix
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/default.nix b/pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/default.nix
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/poetry.lock b/pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/poetry.lock
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/pyproject.toml b/pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/pyproject.toml
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/src.json b/pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/src.json
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/shell-scripts.nix b/pkgs/development/tools/poetry2nix/poetry2nix/shell-scripts.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/aa463a0d1dcc495202049a16a59c8b70269bdcfe.patch
