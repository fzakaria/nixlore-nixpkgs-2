From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/misc/pycdc/default.nix
Date: Sun, 12 Feb 2023 03:49:46 +0000
Message-ID: <215913.patch.bfe119a0af0b@nixpkgs.nixlore.dev>
In-Reply-To: <215913@nixpkgs.nixlore.dev>
References: <215913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215913/commits/bfe119a0af0b41077912b7be73dc636421009047
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: figsoda <figsoda@pm.me>
---
 pkgs/tools/misc/pycdc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/pycdc/default.nix b/pkgs/tools/misc/pycdc/default.nix
index eefefe5de22e..06ec576c1daf 100644
--- a/pkgs/tools/misc/pycdc/default.nix
+++ b/pkgs/tools/misc/pycdc/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "C++ python bytecode disassembler and decompiler";
-    homepage = "https://github.com/zrax/pycdcgpl";
+    homepage = "https://github.com/zrax/pycdc";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ siraben ];
     platforms = platforms.all;
