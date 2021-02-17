From: "Raimon Grau" <raimonster@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metabase: 0.37.8 -> 0.38.0
Date: Wed, 17 Feb 2021 15:58:56 +0000
Message-ID: <113411.patch.1ba30cfcd7e9@nixpkgs.nixlore.dev>
In-Reply-To: <113411@nixpkgs.nixlore.dev>
References: <113411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113411/commits/1ba30cfcd7e955364c56aa2f2f3734ad7d85158d
X-GitHub-Login: kidd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/metabase/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/metabase/default.nix b/pkgs/servers/metabase/default.nix
index 48b5a7195b5b..d64279bf7e17 100644
--- a/pkgs/servers/metabase/default.nix
+++ b/pkgs/servers/metabase/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "metabase";
-  version = "0.37.8";
+  version = "0.38.0";
 
   src = fetchurl {
     url = "https://downloads.metabase.com/v${version}/metabase.jar";
-    sha256 = "sha256-T3isJcnDUvN4TCd9tZA1p46pamhdPSwIKKAOr6+1F30=";
+    sha256 = "170fj2cc7drh6c1dgl60f9n79vfrsw2v57lmds677naxnq254jhp";
   };
 
   nativeBuildInputs = [ makeWrapper ];
