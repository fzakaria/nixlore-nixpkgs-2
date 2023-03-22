From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jflex: 1.8.2 -> 1.9.1
Date: Wed, 22 Mar 2023 02:25:50 +0000
Message-ID: <222456.patch.d7474f4fa713@nixpkgs.nixlore.dev>
In-Reply-To: <222456@nixpkgs.nixlore.dev>
References: <222456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222456/commits/d7474f4fa713eeb2a975fbca186168fdbb120024
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/java/jflex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/java/jflex/default.nix b/pkgs/development/libraries/java/jflex/default.nix
index 4f5a9de7bd5c..90e4d4329d5e 100644
--- a/pkgs/development/libraries/java/jflex/default.nix
+++ b/pkgs/development/libraries/java/jflex/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "jflex";
-  version = "1.8.2";
+  version = "1.9.1";
 
   src = fetchurl {
     url = "http://jflex.de/release/jflex-${version}.tar.gz";
-    sha256 = "1ar7g6zb2xjgnws3j4cqcp86jplhc9av8cpcjdmxw08x6igd5q51";
+    sha256 = "sha256-4MHp7vkf9t8E1z+l6v8T86ArZ5/uFHTlzK4AciTfbfY=";
   };
 
   sourceRoot = "${pname}-${version}";
