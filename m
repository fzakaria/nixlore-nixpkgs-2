From: =?utf-8?q?=C4=BDubo=C5=A1_Lend=C3=A1=C4=8D?= <Arcanum417@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update mt-st to verision 1.4
Date: Mon, 28 Feb 2022 18:25:53 +0000
Message-ID: <162253.patch.57438d486191@nixpkgs.nixlore.dev>
In-Reply-To: <162253@nixpkgs.nixlore.dev>
References: <162253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162253/commits/57438d4861910030069d7cab4ea6ed93892864aa
X-GitHub-Login: Arcanum417
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/mt-st/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/backup/mt-st/default.nix b/pkgs/tools/backup/mt-st/default.nix
index 8c62ad6512e0..cfe95d0ae5e2 100644
--- a/pkgs/tools/backup/mt-st/default.nix
+++ b/pkgs/tools/backup/mt-st/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "mt-st";
-  version = "1.3";
+  version = "1.4";
 
   src = fetchurl {
-    url = "https://github.com/iustin/mt-st/releases/download/mt-st-${version}/mt-st-${version}.tar.gz";
-    sha256 = "b552775326a327cdcc076c431c5cbc4f4e235ac7c41aa931ad83f94cccb9f6de";
+    url = "https://github.com/iustin/mt-st/releases/download/v${version}/mt-st-${version}.tar.gz";
+    sha256 = "f98a4ff02a00f2588ea370bb9560484bf48eb841e2c80a382fc0cd8f1d9a2b4c";
   };
 
   installFlags = [ "PREFIX=$(out)" "EXEC_PREFIX=$(out)" ];
