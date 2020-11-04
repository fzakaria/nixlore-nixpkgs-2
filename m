From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pentobi: 18.1 -> 18.2
Date: Wed, 04 Nov 2020 00:47:32 +0000
Message-ID: <102682.patch.c19550f8b392@nixpkgs.nixlore.dev>
In-Reply-To: <102682@nixpkgs.nixlore.dev>
References: <102682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102682/commits/c19550f8b392386e8762f02ce6aa674fa4b36ceb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/pentobi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/pentobi/default.nix b/pkgs/games/pentobi/default.nix
index 2b5a86ad52c9..700b8cc0fb3e 100644
--- a/pkgs/games/pentobi/default.nix
+++ b/pkgs/games/pentobi/default.nix
@@ -5,12 +5,12 @@
 
 with stdenv.lib;
 stdenv.mkDerivation rec {
-  version = "18.1";
+  version = "18.2";
   pname = "pentobi";
 
   src = fetchurl {
     url = "mirror://sourceforge/pentobi/${pname}-${version}.tar.xz";
-    sha256 = "1vfw61lk9z7dngncmx3fggy5ld7ksdk48dpwnsq2vl5fh3f71qbq";
+    sha256 = "0p87mrd5is3m34ippag2fm9c489jiaafyr0g35cdg862il4kzzhy";
   };
 
   nativeBuildInputs = [ cmake docbook_xsl wrapQtAppsHook ];
