From: "Sebastian Rasmussen" <sebras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jbig2dec: Correct license information.
Date: Fri, 02 Sep 2022 12:30:46 +0000
Message-ID: <189453.patch.b42c6070c6cc@nixpkgs.nixlore.dev>
In-Reply-To: <189453@nixpkgs.nixlore.dev>
References: <189453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189453/commits/b42c6070c6cc27ac79595dce791c39979c5d7e7f
X-GitHub-Login: sebras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/jbig2dec/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/jbig2dec/default.nix b/pkgs/development/libraries/jbig2dec/default.nix
index 6f9d88d63666..6513a761609e 100644
--- a/pkgs/development/libraries/jbig2dec/default.nix
+++ b/pkgs/development/libraries/jbig2dec/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
   meta = {
     homepage = "https://www.jbig2dec.com/";
     description = "Decoder implementation of the JBIG2 image compression format";
-    license = lib.licenses.gpl2Plus;
+    license = lib.licenses.agpl3;
     platforms = lib.platforms.unix;
   };
 }
