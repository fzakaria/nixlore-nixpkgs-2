From: "stovemeerkat" <marvin.heinzelmann@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metabase: 0.36.4 -> 0.37.0.2
Date: Wed, 28 Oct 2020 12:28:48 +0000
Message-ID: <101926.patch.4c7982a2c537@nixpkgs.nixlore.dev>
In-Reply-To: <101926@nixpkgs.nixlore.dev>
References: <101926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101926/commits/4c7982a2c5371a8c94ad7fbdd15464d9cdecb08d
X-GitHub-Login: stovemeerkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/metabase/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/metabase/default.nix b/pkgs/servers/metabase/default.nix
index 2298ecc84ce0..6d75011575ad 100644
--- a/pkgs/servers/metabase/default.nix
+++ b/pkgs/servers/metabase/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "metabase";
-  version = "0.36.4";
+  version = "0.37.0.2";
 
   src = fetchurl {
     url = "http://downloads.metabase.com/v${version}/metabase.jar";
-    sha256 = "1k6f22ii9vga8j9jxipl1r55msxgag0lbkjxw7vf285z1hdhwylq";
+    sha256 = "7f95f9823bdf567d4044925e9f14c820a6b4a176624ec027d911cac33813bf96";
   };
 
   nativeBuildInputs = [ makeWrapper ];
