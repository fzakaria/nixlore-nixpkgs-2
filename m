From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "root: enable root7 (#226351)"
Date: Fri, 28 Apr 2023 02:26:46 +0000
Message-ID: <228633.patch.9092b9b5df31@nixpkgs.nixlore.dev>
In-Reply-To: <228633@nixpkgs.nixlore.dev>
References: <228633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228633/commits/9092b9b5df3114c4db36036fb6c9c949d223ed40
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit cafa2f02fbbcade5c5c257c190061da555d90913.
---
 pkgs/applications/science/misc/root/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
index 2ebfd4a1a87a..037b8dfa09c7 100644
--- a/pkgs/applications/science/misc/root/default.nix
+++ b/pkgs/applications/science/misc/root/default.nix
@@ -191,7 +191,7 @@ stdenv.mkDerivation rec {
     "-Dpythia6=OFF"
     "-Dpythia8=OFF"
     "-Drfio=OFF"
-    "-Droot7=ON"
+    "-Droot7=OFF"
     "-Dsqlite=OFF"
     "-Dssl=ON"
     "-Dtmva=ON"
