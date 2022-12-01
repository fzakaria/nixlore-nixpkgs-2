From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongosh: 1.6.0 -> 1.6.1
Date: Thu, 01 Dec 2022 13:08:14 +0000
Message-ID: <203918.patch.e3bc501e9529@nixpkgs.nixlore.dev>
In-Reply-To: <203918@nixpkgs.nixlore.dev>
References: <203918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203918/commits/e3bc501e95296a47c98aaf82d22f04509a4df4c5
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/mongosh/default.nix    |   28 +-
 .../tools/mongosh/gen/composition.nix         |   17 -
 .../tools/mongosh/gen/packages.nix            | 2210 -----
 pkgs/development/tools/mongosh/generate.sh    |   21 -
 pkgs/development/tools/mongosh/packages.json  |    3 -
 .../mongosh/remove-mongodb-js-precommit.patch | 8366 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |    6 +-
 7 files changed, 8392 insertions(+), 2259 deletions(-)
 delete mode 100644 pkgs/development/tools/mongosh/gen/composition.nix
 delete mode 100644 pkgs/development/tools/mongosh/gen/packages.nix
 delete mode 100755 pkgs/development/tools/mongosh/generate.sh
 delete mode 100644 pkgs/development/tools/mongosh/packages.json
 create mode 100644 pkgs/development/tools/mongosh/remove-mongodb-js-precommit.patch

[nixlore: this patch is 439516 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/tools/mongosh/default.nix b/pkgs/development/tools/mongosh/default.nix
diff --git a/pkgs/development/tools/mongosh/gen/composition.nix b/pkgs/development/tools/mongosh/gen/composition.nix
diff --git a/pkgs/development/tools/mongosh/gen/packages.nix b/pkgs/development/tools/mongosh/gen/packages.nix
diff --git a/pkgs/development/tools/mongosh/generate.sh b/pkgs/development/tools/mongosh/generate.sh
diff --git a/pkgs/development/tools/mongosh/packages.json b/pkgs/development/tools/mongosh/packages.json
diff --git a/pkgs/development/tools/mongosh/remove-mongodb-js-precommit.patch b/pkgs/development/tools/mongosh/remove-mongodb-js-precommit.patch
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/e3bc501e95296a47c98aaf82d22f04509a4df4c5.patch
