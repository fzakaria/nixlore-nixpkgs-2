From: "Moritz Hedtke" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] wordpress: 5.7.2 -> 5.7.3
Date: Sun, 24 Oct 2021 09:54:08 +0000
Message-ID: <142728.patch.ac2dea2208db@nixpkgs.nixlore.dev>
In-Reply-To: <142728@nixpkgs.nixlore.dev>
References: <142728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142728/commits/ac2dea2208db1cc597dfbdc9a2f2019caf46dc94
X-GitHub-Login: kreativmonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/wordpress/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
index 7dbf4054ef27..f285f646bb57 100644
--- a/pkgs/servers/web-apps/wordpress/default.nix
+++ b/pkgs/servers/web-apps/wordpress/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "wordpress";
-  version = "5.7.2";
+  version = "5.7.3";
 
   src = fetchurl {
     url = "https://wordpress.org/${pname}-${version}.tar.gz";
-    sha256 = "sha256-640FIIFZRp0L48szn3tqFQo59QP69nnCVQKEM/UTEhk=";
+    sha256 = "sha256-na/9EdTarI8WnIxe1yCMktz5rcnHywFSQjDhJbV24To=";
   };
 
   installPhase = ''
