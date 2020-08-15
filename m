From: "Hannes Weisbach" <hannes.weisbach@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libngspice: add darwin to platforms
Date: Sat, 15 Aug 2020 17:04:41 +0000
Message-ID: <95513.patch.5b583650e885@nixpkgs.nixlore.dev>
In-Reply-To: <95513@nixpkgs.nixlore.dev>
References: <95513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95513/commits/5b583650e885c4e9653cf92464afc77b104bcb5a
X-GitHub-Login: hannesweisbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libngspice/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libngspice/default.nix b/pkgs/development/libraries/libngspice/default.nix
index 3f5ba26d5a4b..e1b9e4f0bdca 100644
--- a/pkgs/development/libraries/libngspice/default.nix
+++ b/pkgs/development/libraries/libngspice/default.nix
@@ -21,6 +21,6 @@ stdenv.mkDerivation rec {
     homepage = "http://ngspice.sourceforge.net";
     license = with licenses; [ bsd3 gpl2Plus lgpl2Plus ]; # See https://sourceforge.net/p/ngspice/ngspice/ci/master/tree/COPYING
     maintainers = with maintainers; [ bgamari ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
