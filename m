From: "devhell" <devhell@mailfresser.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zettlr: 2.1.2 -> 2.1.3
Date: Tue, 01 Feb 2022 13:41:32 +0000
Message-ID: <157701.patch.968cf4865781@nixpkgs.nixlore.dev>
In-Reply-To: <157701@nixpkgs.nixlore.dev>
References: <157701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157701/commits/968cf4865781c9b3abe209bb63e7240c816adde4
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/zettlr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/zettlr/default.nix b/pkgs/applications/misc/zettlr/default.nix
index 3006d5022ebc..bb7425f2e673 100644
--- a/pkgs/applications/misc/zettlr/default.nix
+++ b/pkgs/applications/misc/zettlr/default.nix
@@ -10,11 +10,11 @@
 # Based on https://gist.github.com/msteen/96cb7df66a359b827497c5269ccbbf94 and joplin-desktop nixpkgs.
 let
   pname = "zettlr";
-  version = "2.1.2";
+  version = "2.1.3";
   name = "${pname}-${version}";
   src = fetchurl {
     url = "https://github.com/Zettlr/Zettlr/releases/download/v${version}/Zettlr-${version}-x86_64.appimage";
-    sha256 = "sha256-gfq5eXSoEfOb3FVAv/iDDSGeEeZxFRp4BFtwf87WQGE=";
+    sha256 = "sha256-prUKMtM9qf34OXaMjuWa1jTZ+2tn99rVJBdqk1El3zs=";
   };
   appimageContents = appimageTools.extractType2 {
     inherit name src;
