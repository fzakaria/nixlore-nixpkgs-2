From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdiscid: broaden platforms
Date: Tue, 24 Jan 2023 10:10:39 +0000
Message-ID: <212405.patch.26a238e73182@nixpkgs.nixlore.dev>
In-Reply-To: <212405@nixpkgs.nixlore.dev>
References: <212405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212405/commits/26a238e731822240b5b82a4061a4c4d19b805d6f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine for FreeBSD and NetBSD, and website mentions Windows and
"generic" support.

(cherry picked from commit e9d1a790747bc2ab5251a376a2941c9fc8e0b113)
---
 pkgs/development/libraries/libdiscid/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libdiscid/default.nix b/pkgs/development/libraries/libdiscid/default.nix
index 3021aced93f6..7a073b143b93 100644
--- a/pkgs/development/libraries/libdiscid/default.nix
+++ b/pkgs/development/libraries/libdiscid/default.nix
@@ -20,6 +20,6 @@ stdenv.mkDerivation rec {
     homepage = "http://musicbrainz.org/doc/libdiscid";
     maintainers = with maintainers; [ ehmry ];
     license = licenses.lgpl21;
-    platforms = platforms.linux ++ platforms.darwin;
+    platforms = platforms.all;
   };
 }
