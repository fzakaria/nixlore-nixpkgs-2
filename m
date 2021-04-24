From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] libutp: init at 2018-05-15
Date: Sat, 24 Apr 2021 10:39:38 +0000
Message-ID: <120512.patch.a90a3d7d86c0@nixpkgs.nixlore.dev>
In-Reply-To: <120512@nixpkgs.nixlore.dev>
References: <120512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120512/commits/a90a3d7d86c0e22b0e1ad4ccc2d9e4735d7cf873
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libutp/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/libutp/default.nix b/pkgs/development/libraries/libutp/default.nix
index ee40ee720eab..83ed3d9baf2d 100644
--- a/pkgs/development/libraries/libutp/default.nix
+++ b/pkgs/development/libraries/libutp/default.nix
@@ -5,12 +5,12 @@
 
 stdenv.mkDerivation rec {
   pname = "libutp";
-  version = "0.1";
+  version = "unstable-2018-05-15";
 
   src = fetchFromGitHub {
-    owner = "transmission";
-    repo = "${pname}";
-    rev = "fda9f4b3db97ccb243fcbed2ce280eb4135d705b";
+    owner = "bittorrent";
+    repo = pname;
+    rev = "2b364cbb0650bdab64a5de2abb4518f9f228ec44";
     sha256 = "0z94v27c4aki4giq7551g1gnycxvi2inm2rfjmzqkc34w0n9kyqa";
   };
 
@@ -24,4 +24,3 @@ stdenv.mkDerivation rec {
     maintainers = [ maintainers.onny ];
   };
 }
-
