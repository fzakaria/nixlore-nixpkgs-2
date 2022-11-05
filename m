From: "Benjamin Isbarn" <bei@crosscan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] photoprism: init at 221102-905925b4d
Date: Sat, 05 Nov 2022 10:34:15 +0000
Message-ID: <199674.patch.106a616eaefe@nixpkgs.nixlore.dev>
In-Reply-To: <199674@nixpkgs.nixlore.dev>
References: <199674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199674/commits/106a616eaefe8561ccfedddc435e4cc946be7756
X-GitHub-Login: BeneSim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages.json          |     1 +
 .../node-packages/node-packages.nix           | 10814 ++++++++++------
 pkgs/development/node-packages/overrides.nix  |     4 +
 pkgs/servers/photoprism/backend.nix           |    38 +
 pkgs/servers/photoprism/default.nix           |    86 +
 pkgs/servers/photoprism/frontend.nix          |    47 +
 pkgs/servers/photoprism/libtensorflow.nix     |    85 +
 pkgs/servers/photoprism/package.json          |   123 +
 pkgs/top-level/all-packages.nix               |     2 +
 9 files changed, 7371 insertions(+), 3829 deletions(-)
 create mode 100644 pkgs/servers/photoprism/backend.nix
 create mode 100644 pkgs/servers/photoprism/default.nix
 create mode 100644 pkgs/servers/photoprism/frontend.nix
 create mode 100644 pkgs/servers/photoprism/libtensorflow.nix
 create mode 100644 pkgs/servers/photoprism/package.json

[nixlore: this patch is 901520 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
diff --git a/pkgs/servers/photoprism/backend.nix b/pkgs/servers/photoprism/backend.nix
diff --git a/pkgs/servers/photoprism/default.nix b/pkgs/servers/photoprism/default.nix
diff --git a/pkgs/servers/photoprism/frontend.nix b/pkgs/servers/photoprism/frontend.nix
diff --git a/pkgs/servers/photoprism/libtensorflow.nix b/pkgs/servers/photoprism/libtensorflow.nix
diff --git a/pkgs/servers/photoprism/package.json b/pkgs/servers/photoprism/package.json
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/106a616eaefe8561ccfedddc435e4cc946be7756.patch
