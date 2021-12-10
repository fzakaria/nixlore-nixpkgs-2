From: "Flakebi" <flakebi@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ackee: init at 3.3.0
Date: Fri, 10 Dec 2021 01:45:49 +0000
Message-ID: <149958.patch.56bd1e0dd34c@nixpkgs.nixlore.dev>
In-Reply-To: <149958@nixpkgs.nixlore.dev>
References: <149958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149958/commits/56bd1e0dd34c4554d87e789c84b397a9d967ebb6
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2205.section.xml |    8 +
 .../manual/release-notes/rl-2205.section.md   |    2 +
 nixos/modules/module-list.nix                 |    1 +
 nixos/modules/services/web-apps/ackee.nix     |  143 +
 nixos/tests/ackee.nix                         |   55 +
 nixos/tests/all-tests.nix                     |    1 +
 pkgs/servers/web-apps/ackee/default.nix       |   40 +
 pkgs/servers/web-apps/ackee/package.json      |  108 +
 pkgs/servers/web-apps/ackee/yarn.lock         | 8224 +++++++++++++++
 pkgs/servers/web-apps/ackee/yarn.nix          | 8949 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |    2 +
 11 files changed, 17533 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/ackee.nix
 create mode 100644 nixos/tests/ackee.nix
 create mode 100644 pkgs/servers/web-apps/ackee/default.nix
 create mode 100644 pkgs/servers/web-apps/ackee/package.json
 create mode 100644 pkgs/servers/web-apps/ackee/yarn.lock
 create mode 100644 pkgs/servers/web-apps/ackee/yarn.nix

[nixlore: this patch is 758949 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
diff --git a/nixos/modules/services/web-apps/ackee.nix b/nixos/modules/services/web-apps/ackee.nix
diff --git a/nixos/tests/ackee.nix b/nixos/tests/ackee.nix
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
diff --git a/pkgs/servers/web-apps/ackee/default.nix b/pkgs/servers/web-apps/ackee/default.nix
diff --git a/pkgs/servers/web-apps/ackee/package.json b/pkgs/servers/web-apps/ackee/package.json
diff --git a/pkgs/servers/web-apps/ackee/yarn.lock b/pkgs/servers/web-apps/ackee/yarn.lock
diff --git a/pkgs/servers/web-apps/ackee/yarn.nix b/pkgs/servers/web-apps/ackee/yarn.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/56bd1e0dd34c4554d87e789c84b397a9d967ebb6.patch
