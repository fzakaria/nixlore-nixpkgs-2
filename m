From: "Ryan Lahfa" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] Address PR comments (2)
Date: Sun, 16 Jan 2022 22:22:22 +0000
Message-ID: <155269.patch.fb4f04cf2bb3@nixpkgs.nixlore.dev>
In-Reply-To: <155269@nixpkgs.nixlore.dev>
References: <155269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155269/commits/fb4f04cf2bb35718fd12b7ac881a08bd49c4bf56
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/socketio-client/update.sh | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/socketio-client/update.sh b/pkgs/development/python-modules/socketio-client/update.sh
index 79851c802d11..e69de29bb2d1 100755
--- a/pkgs/development/python-modules/socketio-client/update.sh
+++ b/pkgs/development/python-modules/socketio-client/update.sh
@@ -1,5 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p nix-update
-set -eu -o pipefail
-
-nix-update python3Packages.socketio-client
