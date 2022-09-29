From: "Solene Rapenne" <solene.rapenne@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] makefile2graph: unstable-2018-01-03 -> 2021.11.06
Date: Thu, 29 Sep 2022 05:40:37 +0000
Message-ID: <193458.patch.5dd4efaf9545@nixpkgs.nixlore.dev>
In-Reply-To: <193458@nixpkgs.nixlore.dev>
References: <193458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193458/commits/5dd4efaf95453f4201245f0888948df07040d3bb
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/makefile2graph/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/analysis/makefile2graph/default.nix b/pkgs/development/tools/analysis/makefile2graph/default.nix
index 5c286e629547..dea310ede42e 100644
--- a/pkgs/development/tools/analysis/makefile2graph/default.nix
+++ b/pkgs/development/tools/analysis/makefile2graph/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "makefile2graph";
-  version = "unstable-2018-01-03";
+  version = "2021.11.06";
 
   src = fetchFromGitHub {
     owner = "lindenb";
     repo = "makefile2graph";
-    rev = "61fb95a5ba91c20236f5e4deb11127c34b47091f";
-    sha256 = "07hq40bl48i8ka35fcciqcafpd8k9rby1wf4vl2p53v0665xaghr";
+    rev = "refs/tags/${version}";
+    hash = "sha256-4jyftC0eCJ13X/L4uEWhT5FA5/UXUmSHSoba89GSySQ=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
