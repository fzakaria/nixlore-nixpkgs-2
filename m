From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stashcat: 6.59.0 -> 6.60.1
Date: Sun, 13 Dec 2026 03:19:37 +0000
Message-ID: <601654.patch.4c640bfbe86c@nixpkgs.nixlore.dev>
In-Reply-To: <601654@nixpkgs.nixlore.dev>
References: <601654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601654/commits/4c640bfbe86c420e04dd6cf4e2a3da7172791c52
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stashcat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stashcat/package.nix b/pkgs/by-name/st/stashcat/package.nix
index 6f8b3f0471a8..80f28faef081 100644
--- a/pkgs/by-name/st/stashcat/package.nix
+++ b/pkgs/by-name/st/stashcat/package.nix
@@ -24,11 +24,11 @@
 stdenv.mkDerivation (finalAttrs: {
 
   pname = "stashcat";
-  version = "6.59.0";
+  version = "6.60.1";
 
   src = fetchurl {
     url = "http://deb.stashcat.com/repo01/dists/stashcat-dc/main/binary-amd64/stashcat-dc/${finalAttrs.pname}_${finalAttrs.version}_amd64.deb";
-    hash = "sha512-ezOPPwJTDLLz81ddZg6Tft4ta3Jh1LQPZEAHz94oIDoc9fM9Tn5Qj3IAncvDKDXE5bEzKohWfhC1dEOZYGT8UQ==";
+    hash = "sha512-dphv9a0NdvMMpIKZsLUe9N8FKnYuRU0E/P5DdEmwDVvey9olLI+yYx/qUlxOSbgC4qCqSf+IBV7umkzRjSLikA==";
   };
 
   strictDeps = true;
