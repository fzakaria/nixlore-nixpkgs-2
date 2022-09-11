From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sticky: 1.12 -> 21
Date: Sun, 11 Sep 2022 11:37:00 +0000
Message-ID: <190773.patch.888c60f2ce51@nixpkgs.nixlore.dev>
In-Reply-To: <190773@nixpkgs.nixlore.dev>
References: <190773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190773/commits/888c60f2ce51bc6c5e0ac66454f8fd082e8407f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/sticky/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/sticky/default.nix b/pkgs/applications/misc/sticky/default.nix
index 98c844c696ce..782e891de3f3 100644
--- a/pkgs/applications/misc/sticky/default.nix
+++ b/pkgs/applications/misc/sticky/default.nix
@@ -11,14 +11,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "sticky";
-  version = "1.12";
+  version = "21";
   format = "other";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = pname;
-    rev = version;
-    hash = "sha256-kAO8Qz4bTn3+YeIXAvPZ1SpKgn+g+rBgi9+TaqL1vOY=";
+    rev = "refs/tags/master.mint${version}";
+    hash = "sha256-O1KNyIXUNsxFR7OBQz2P3VG5ABc6/P+zC5njxY4pXIc=";
   };
 
   postPatch = ''
