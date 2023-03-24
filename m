From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poetry2nix: 1.39.1 -> 1.40.0
Date: Fri, 24 Mar 2023 01:01:05 +0000
Message-ID: <222820.patch.096cb0ea3797@nixpkgs.nixlore.dev>
In-Reply-To: <222820@nixpkgs.nixlore.dev>
References: <222820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222820/commits/096cb0ea379786b8f0e1ba06ed4285f4b5503545
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/poetry2nix/poetry2nix/default.nix   |   53 +-
 .../poetry2nix/fetch_from_legacy.py           |    6 +
 .../poetry2nix/poetry2nix/hooks/default.nix   |   65 +-
 .../hooks/python-requires-patch-hook.py       |   79 +
 .../hooks/python-requires-patch-hook.sh       |    7 +
 .../tools/poetry2nix/poetry2nix/lib.nix       |    2 +-
 .../poetry2nix/poetry2nix/mk-poetry-dep.nix   |   24 +-
 .../poetry2nix/overrides/build-systems.json   | 1162 +++++++++-
 .../poetry2nix/overrides/default.nix          |  370 +++-
 .../tools/poetry2nix/poetry2nix/pep425.nix    |    2 +-
 .../poetry2nix/pkgs/poetry/poetry.lock        | 1952 +++++++++--------
 .../poetry2nix/pkgs/poetry/pyproject.toml     |   57 +-
 .../poetry2nix/pkgs/poetry/src.json           |    4 +-
 13 files changed, 2651 insertions(+), 1132 deletions(-)
 create mode 100644 pkgs/development/tools/poetry2nix/poetry2nix/hooks/python-requires-patch-hook.py
 create mode 100644 pkgs/development/tools/poetry2nix/poetry2nix/hooks/python-requires-patch-hook.sh

[nixlore: this patch is 332121 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/default.nix b/pkgs/development/tools/poetry2nix/poetry2nix/default.nix
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/fetch_from_legacy.py b/pkgs/development/tools/poetry2nix/poetry2nix/fetch_from_legacy.py
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/hooks/default.nix b/pkgs/development/tools/poetry2nix/poetry2nix/hooks/default.nix
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/hooks/python-requires-patch-hook.py b/pkgs/development/tools/poetry2nix/poetry2nix/hooks/python-requires-patch-hook.py
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/hooks/python-requires-patch-hook.sh b/pkgs/development/tools/poetry2nix/poetry2nix/hooks/python-requires-patch-hook.sh
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/lib.nix b/pkgs/development/tools/poetry2nix/poetry2nix/lib.nix
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/mk-poetry-dep.nix b/pkgs/development/tools/poetry2nix/poetry2nix/mk-poetry-dep.nix
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/overrides/build-systems.json b/pkgs/development/tools/poetry2nix/poetry2nix/overrides/build-systems.json
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/overrides/default.nix b/pkgs/development/tools/poetry2nix/poetry2nix/overrides/default.nix
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/pep425.nix b/pkgs/development/tools/poetry2nix/poetry2nix/pep425.nix
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/poetry.lock b/pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/poetry.lock
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/pyproject.toml b/pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/pyproject.toml
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/src.json b/pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/src.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/096cb0ea379786b8f0e1ba06ed4285f4b5503545.patch
