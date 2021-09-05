From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mirakurun: build with yarn2nix
Date: Sun, 05 Sep 2021 16:21:58 +0000
Message-ID: <136794.patch.342966e0d339@nixpkgs.nixlore.dev>
In-Reply-To: <136794@nixpkgs.nixlore.dev>
References: <136794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136794/commits/342966e0d33997134652cd7d0e64c1d3ef762ee0
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/video/mirakurun.nix    |    2 +-
 pkgs/applications/video/mirakurun/default.nix |   95 +
 .../video/mirakurun/nix-filesystem.patch      |   46 +
 .../applications/video/mirakurun/package.json |  129 +
 pkgs/applications/video/mirakurun/update.nix  |   55 +
 pkgs/applications/video/mirakurun/yarn.lock   | 3232 ++++++++++++++
 pkgs/applications/video/mirakurun/yarn.nix    | 3765 +++++++++++++++++
 pkgs/development/node-packages/default.nix    |   30 -
 .../node-packages/node-packages.json          |    1 -
 pkgs/top-level/all-packages.nix               |    2 +-
 10 files changed, 7324 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/applications/video/mirakurun/default.nix
 create mode 100644 pkgs/applications/video/mirakurun/nix-filesystem.patch
 create mode 100644 pkgs/applications/video/mirakurun/package.json
 create mode 100644 pkgs/applications/video/mirakurun/update.nix
 create mode 100644 pkgs/applications/video/mirakurun/yarn.lock
 create mode 100644 pkgs/applications/video/mirakurun/yarn.nix

[nixlore: this patch is 304969 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/modules/services/video/mirakurun.nix b/nixos/modules/services/video/mirakurun.nix
diff --git a/pkgs/applications/video/mirakurun/default.nix b/pkgs/applications/video/mirakurun/default.nix
diff --git a/pkgs/applications/video/mirakurun/nix-filesystem.patch b/pkgs/applications/video/mirakurun/nix-filesystem.patch
diff --git a/pkgs/applications/video/mirakurun/package.json b/pkgs/applications/video/mirakurun/package.json
diff --git a/pkgs/applications/video/mirakurun/update.nix b/pkgs/applications/video/mirakurun/update.nix
diff --git a/pkgs/applications/video/mirakurun/yarn.lock b/pkgs/applications/video/mirakurun/yarn.lock
diff --git a/pkgs/applications/video/mirakurun/yarn.nix b/pkgs/applications/video/mirakurun/yarn.nix
diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/342966e0d33997134652cd7d0e64c1d3ef762ee0.patch
