From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dictdDBs.wiktionary: 20220420 -> 20221201
Date: Mon, 02 May 2022 02:48:20 +0000
Message-ID: <171186.patch.de7c181588e3@nixpkgs.nixlore.dev>
In-Reply-To: <171186@nixpkgs.nixlore.dev>
References: <171186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171186/commits/de7c181588e369c7b0d2d8e8621a4d93c6a2339a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dict/wiktionary/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/dict/wiktionary/default.nix b/pkgs/servers/dict/wiktionary/default.nix
index 03f60f694c53..ed7f80586aaf 100644
--- a/pkgs/servers/dict/wiktionary/default.nix
+++ b/pkgs/servers/dict/wiktionary/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "dict-db-wiktionary";
-  version = "20220420";
+  version = "20221201";
 
   src = fetchurl {
     url = "https://dumps.wikimedia.org/enwiktionary/${version}/enwiktionary-${version}-pages-articles.xml.bz2";
-    sha256 = "qsha26LL2513SDtriE/0zdPX1zlnpzk1KKk+R9dSdew=";
+    sha256 = "3RSbA5BYY+tk9vWD6Q/JrxwnnhWRr5uI2h6f1srME64=";
   };
 
   # script in nixpkgs does not support python2
