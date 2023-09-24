From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgrok: move to node-packages.nix
Date: Sun, 24 Sep 2023 18:25:30 +0000
Message-ID: <257121.patch.d8b16f741886@nixpkgs.nixlore.dev>
In-Reply-To: <257121@nixpkgs.nixlore.dev>
References: <257121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257121/commits/d8b16f741886704c3d9b3983d61c6ad448b5a623
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages.json          |    1 +
 .../node-packages/node-packages.nix           | 5863 +++++++++-------
 .../pgrok/add_version_to_package.json.patch   |   11 -
 .../networking/pgrok/build-deps/package.json  |   38 +
 pkgs/tools/networking/pgrok/default.nix       |   14 +-
 pkgs/tools/networking/pgrok/package-lock.json | 5977 -----------------
 pkgs/tools/networking/pgrok/update.sh         |   78 +-
 pkgs/tools/networking/pgrok/web.nix           |   49 +-
 8 files changed, 3461 insertions(+), 8570 deletions(-)
 delete mode 100644 pkgs/tools/networking/pgrok/add_version_to_package.json.patch
 create mode 100644 pkgs/tools/networking/pgrok/build-deps/package.json
 delete mode 100644 pkgs/tools/networking/pgrok/package-lock.json

[nixlore: this patch is 687359 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
diff --git a/pkgs/tools/networking/pgrok/add_version_to_package.json.patch b/pkgs/tools/networking/pgrok/add_version_to_package.json.patch
diff --git a/pkgs/tools/networking/pgrok/build-deps/package.json b/pkgs/tools/networking/pgrok/build-deps/package.json
diff --git a/pkgs/tools/networking/pgrok/default.nix b/pkgs/tools/networking/pgrok/default.nix
diff --git a/pkgs/tools/networking/pgrok/package-lock.json b/pkgs/tools/networking/pgrok/package-lock.json
diff --git a/pkgs/tools/networking/pgrok/update.sh b/pkgs/tools/networking/pgrok/update.sh
diff --git a/pkgs/tools/networking/pgrok/web.nix b/pkgs/tools/networking/pgrok/web.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/d8b16f741886704c3d9b3983d61c6ad448b5a623.patch
