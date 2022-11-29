From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meshcentral: 1.0.18 -> 1.1.0
Date: Tue, 29 Nov 2022 19:20:02 +0000
Message-ID: <203646.patch.1825be4b25d5@nixpkgs.nixlore.dev>
In-Reply-To: <203646@nixpkgs.nixlore.dev>
References: <203646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203646/commits/1825be4b25d58d802900a4a60991c92ad67d1599
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 54dba44317a34835dca271c5b265770c20284bfc)
---
 pkgs/tools/admin/meshcentral/default.nix      |   14 +-
 .../meshcentral/fix-js-include-paths.patch    |   31 +
 pkgs/tools/admin/meshcentral/package.json     |   28 +-
 pkgs/tools/admin/meshcentral/yarn.lock        | 4318 ++++++++++++-----
 pkgs/tools/admin/meshcentral/yarn.nix         | 4246 ++++++++++++----
 5 files changed, 6549 insertions(+), 2088 deletions(-)
 create mode 100644 pkgs/tools/admin/meshcentral/fix-js-include-paths.patch

[nixlore: this patch is 785356 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/admin/meshcentral/default.nix b/pkgs/tools/admin/meshcentral/default.nix
diff --git a/pkgs/tools/admin/meshcentral/fix-js-include-paths.patch b/pkgs/tools/admin/meshcentral/fix-js-include-paths.patch
diff --git a/pkgs/tools/admin/meshcentral/package.json b/pkgs/tools/admin/meshcentral/package.json
diff --git a/pkgs/tools/admin/meshcentral/yarn.lock b/pkgs/tools/admin/meshcentral/yarn.lock
diff --git a/pkgs/tools/admin/meshcentral/yarn.nix b/pkgs/tools/admin/meshcentral/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/1825be4b25d58d802900a4a60991c92ad67d1599.patch
