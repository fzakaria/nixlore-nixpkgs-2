From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] diffoscope: add acl for getfacl
Date: Tue, 04 Jul 2023 18:25:14 +0000
Message-ID: <241538.patch.0694a4bca081@nixpkgs.nixlore.dev>
In-Reply-To: <241538@nixpkgs.nixlore.dev>
References: <241538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241538/commits/0694a4bca081107b524ad27dcc964da675cffca1
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/diffoscope/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/diffoscope/default.nix b/pkgs/tools/misc/diffoscope/default.nix
index 7a3000563435..5594fd14496d 100644
--- a/pkgs/tools/misc/diffoscope/default.nix
+++ b/pkgs/tools/misc/diffoscope/default.nix
@@ -117,7 +117,6 @@ python3.pkgs.buildPythonApplication rec {
   # aapt2
   # dexdump
   # docx2txt
-  # getfacl
   # lipo
   # otool
   # r2pipe
@@ -170,6 +169,7 @@ python3.pkgs.buildPythonApplication rec {
     tlsh
   ]) ++ lib.optionals enableBloat ([
     abootimg
+    acl
     apksigcopier
     apksigner
     cbfstool
