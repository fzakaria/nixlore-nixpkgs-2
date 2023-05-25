From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mirakurun: use node 18
Date: Thu, 25 May 2023 12:48:27 +0000
Message-ID: <233988.patch.1c34225a4ee3@nixpkgs.nixlore.dev>
In-Reply-To: <233988@nixpkgs.nixlore.dev>
References: <233988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233988/commits/1c34225a4ee3b8af6576425dd6a88bb59d21d148
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relates to #229910.

(cherry picked from commit c3346f87c46d8abb7a2037714c8d4f848a140c58)
---
 nixos/modules/services/video/mirakurun.nix    |    6 +-
 pkgs/applications/video/mirakurun/default.nix |   98 +-
 .../video/mirakurun/fix-musl-detection.patch  |   29 +
 pkgs/applications/video/mirakurun/mirakurun.1 |   44 +
 .../applications/video/mirakurun/package.json |  129 -
 pkgs/applications/video/mirakurun/update.nix  |   51 -
 pkgs/applications/video/mirakurun/yarn.lock   | 3232 --------------
 pkgs/applications/video/mirakurun/yarn.nix    | 3765 -----------------
 pkgs/top-level/all-packages.nix               |    8 +-
 9 files changed, 117 insertions(+), 7245 deletions(-)
 create mode 100644 pkgs/applications/video/mirakurun/fix-musl-detection.patch
 create mode 100644 pkgs/applications/video/mirakurun/mirakurun.1
 delete mode 100644 pkgs/applications/video/mirakurun/package.json
 delete mode 100644 pkgs/applications/video/mirakurun/update.nix
 delete mode 100644 pkgs/applications/video/mirakurun/yarn.lock
 delete mode 100644 pkgs/applications/video/mirakurun/yarn.nix

[nixlore: this patch is 304575 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/modules/services/video/mirakurun.nix b/nixos/modules/services/video/mirakurun.nix
diff --git a/pkgs/applications/video/mirakurun/default.nix b/pkgs/applications/video/mirakurun/default.nix
diff --git a/pkgs/applications/video/mirakurun/fix-musl-detection.patch b/pkgs/applications/video/mirakurun/fix-musl-detection.patch
diff --git a/pkgs/applications/video/mirakurun/mirakurun.1 b/pkgs/applications/video/mirakurun/mirakurun.1
diff --git a/pkgs/applications/video/mirakurun/package.json b/pkgs/applications/video/mirakurun/package.json
diff --git a/pkgs/applications/video/mirakurun/update.nix b/pkgs/applications/video/mirakurun/update.nix
diff --git a/pkgs/applications/video/mirakurun/yarn.lock b/pkgs/applications/video/mirakurun/yarn.lock
diff --git a/pkgs/applications/video/mirakurun/yarn.nix b/pkgs/applications/video/mirakurun/yarn.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/1c34225a4ee3b8af6576425dd6a88bb59d21d148.patch
