From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elmPackages.nodejs: 14.19.3 -> 14.20.0
Date: Sat, 09 Jul 2022 05:37:57 +0000
Message-ID: <180808.patch.d9af12f1e91c@nixpkgs.nixlore.dev>
In-Reply-To: <180808@nixpkgs.nixlore.dev>
References: <180808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180808/commits/d9af12f1e91c60fb6966188f2d9e0a6dd4690968
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f62dd754333d0a113e0f51cdf7267427278023e2)
---
 pkgs/development/web/nodejs/v14.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v14.nix b/pkgs/development/web/nodejs/v14.nix
index 7cae7dd557a2..ab2d2c01bc18 100644
--- a/pkgs/development/web/nodejs/v14.nix
+++ b/pkgs/development/web/nodejs/v14.nix
@@ -7,7 +7,7 @@ let
 in
   buildNodejs {
     inherit enableNpm;
-    version = "14.19.3";
-    sha256 = "sha256-XPRbHxrKd1I6zzYkDB1TqZknkHCncR6r8jNG+IsMyZQ=";
+    version = "14.20.0";
+    sha256 = "0slrcgiwwn8isp2ih5i2v1d6lsafz7bg6qwxf2lydlc9i14rhl1b";
     patches = lib.optional stdenv.isDarwin ./bypass-xcodebuild.diff;
   }
