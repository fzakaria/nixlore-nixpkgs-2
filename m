From: "Ryan Lahfa" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] PR: address suggestion (3)
Date: Sun, 16 Jan 2022 22:35:15 +0000
Message-ID: <155273.patch.4d85e596e7b7@nixpkgs.nixlore.dev>
In-Reply-To: <155273@nixpkgs.nixlore.dev>
References: <155273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155273/commits/4d85e596e7b73ac998743848a59cdc32bda082be
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/networking/ripe-atlas-tools/update.sh | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/tools/networking/ripe-atlas-tools/update.sh b/pkgs/tools/networking/ripe-atlas-tools/update.sh
index 7382429102a6..e69de29bb2d1 100755
--- a/pkgs/tools/networking/ripe-atlas-tools/update.sh
+++ b/pkgs/tools/networking/ripe-atlas-tools/update.sh
@@ -1,5 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p nix-update
-set -eu -o pipefail
-
-nix-update ripe-atlas-tools
