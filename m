From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jitsi-videobridge: 2.1-595-g3637fda4 -> 2.1-634-gff8609ad
Date: Sat, 12 Mar 2022 07:11:59 +0000
Message-ID: <163778.patch.0bf3b42a8471@nixpkgs.nixlore.dev>
In-Reply-To: <163778@nixpkgs.nixlore.dev>
References: <163778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163778/commits/0bf3b42a8471cffadc6ff21241bc115442fede8c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jitsi-videobridge/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/jitsi-videobridge/default.nix b/pkgs/servers/jitsi-videobridge/default.nix
index a7a6667d6bfa..4fab03895cc8 100644
--- a/pkgs/servers/jitsi-videobridge/default.nix
+++ b/pkgs/servers/jitsi-videobridge/default.nix
@@ -2,10 +2,10 @@
 
 let
   pname = "jitsi-videobridge2";
-  version = "2.1-595-g3637fda4";
+  version = "2.1-634-gff8609ad";
   src = fetchurl {
     url = "https://download.jitsi.org/stable/${pname}_${version}-1_all.deb";
-    sha256 = "vwn9C8M3wwiIqwxAu1MDe2ra2SCQ2Hssco5J/xUFoKM=";
+    sha256 = "zPtaAjuiWLP4u1uBb2LiaUhO8Jr+n13nUrMVawUpxIE=";
   };
 in
 stdenv.mkDerivation {
