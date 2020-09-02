From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] balena-cli: init at 12.25.2
Date: Wed, 02 Sep 2020 15:53:19 +0000
Message-ID: <96961.patch.79554e1cc373@nixpkgs.nixlore.dev>
In-Reply-To: <96961@nixpkgs.nixlore.dev>
References: <96961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96961/commits/79554e1cc373060d199e2a2c5e416f7ebd8fd2dd
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/balena-cli/composition.nix          |    21 +
 pkgs/development/tools/balena-cli/default.nix |    13 +
 .../development/tools/balena-cli/node-env.nix |   542 +
 .../balena-cli/node-packages-generated.nix    | 12198 ++++++++++++++++
 .../tools/balena-cli/node-packages.json       |     3 +
 .../tools/balena-cli/supplement.json          |     4 +
 .../tools/balena-cli/supplement.nix           |   698 +
 pkgs/development/tools/balena-cli/update.sh   |    25 +
 pkgs/top-level/all-packages.nix               |     2 +
 9 files changed, 13506 insertions(+)
 create mode 100644 pkgs/development/tools/balena-cli/composition.nix
 create mode 100644 pkgs/development/tools/balena-cli/default.nix
 create mode 100644 pkgs/development/tools/balena-cli/node-env.nix
 create mode 100644 pkgs/development/tools/balena-cli/node-packages-generated.nix
 create mode 100644 pkgs/development/tools/balena-cli/node-packages.json
 create mode 100644 pkgs/development/tools/balena-cli/supplement.json
 create mode 100644 pkgs/development/tools/balena-cli/supplement.nix
 create mode 100755 pkgs/development/tools/balena-cli/update.sh

[nixlore: this patch is 494524 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/tools/balena-cli/composition.nix b/pkgs/development/tools/balena-cli/composition.nix
diff --git a/pkgs/development/tools/balena-cli/default.nix b/pkgs/development/tools/balena-cli/default.nix
diff --git a/pkgs/development/tools/balena-cli/node-env.nix b/pkgs/development/tools/balena-cli/node-env.nix
diff --git a/pkgs/development/tools/balena-cli/node-packages-generated.nix b/pkgs/development/tools/balena-cli/node-packages-generated.nix
diff --git a/pkgs/development/tools/balena-cli/node-packages.json b/pkgs/development/tools/balena-cli/node-packages.json
diff --git a/pkgs/development/tools/balena-cli/supplement.json b/pkgs/development/tools/balena-cli/supplement.json
diff --git a/pkgs/development/tools/balena-cli/supplement.nix b/pkgs/development/tools/balena-cli/supplement.nix
diff --git a/pkgs/development/tools/balena-cli/update.sh b/pkgs/development/tools/balena-cli/update.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/79554e1cc373060d199e2a2c5e416f7ebd8fd2dd.patch
