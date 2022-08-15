From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] monero-gui: 0.17.3.2 -> 0.18.1.0
Date: Mon, 15 Aug 2022 12:07:36 +0000
Message-ID: <186792.patch.b9548f04d2e0@nixpkgs.nixlore.dev>
In-Reply-To: <186792@nixpkgs.nixlore.dev>
References: <186792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186792/commits/b9548f04d2e0bb1dbbaceeb8917148b79647e028
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 749e42f16d8fbaa1b5c814c4a7dc17b937d2f67d)
---
 pkgs/applications/blockchains/monero-gui/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/blockchains/monero-gui/default.nix b/pkgs/applications/blockchains/monero-gui/default.nix
index 6b2cc4a7f928..6627c29d9951 100644
--- a/pkgs/applications/blockchains/monero-gui/default.nix
+++ b/pkgs/applications/blockchains/monero-gui/default.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation rec {
   pname = "monero-gui";
-  version = "0.17.3.2";
+  version = "0.18.1.0";
 
   src = fetchFromGitHub {
-    owner  = "monero-project";
-    repo   = "monero-gui";
-    rev    = "v${version}";
-    sha256 = "10gincmgc0qpsgm94m1fqfy9j8jn9g1gjk12lcqnf77kvcnz37hq";
+    owner = "monero-project";
+    repo = "monero-gui";
+    rev = "v${version}";
+    sha256 = "sha256-XL7DV4YD/U6RiqgdYJf6zFfvJWlOx//4YVmnc51riiE=";
   };
 
   nativeBuildInputs = [
