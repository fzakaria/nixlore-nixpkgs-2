From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mu: 1.4.7 -> 1.4.8
Date: Sat, 06 Jun 2020 13:22:45 +0000
Message-ID: <89646.patch.fa9cc999ebb8@nixpkgs.nixlore.dev>
In-Reply-To: <89646@nixpkgs.nixlore.dev>
References: <89646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89646/commits/fa9cc999ebb811373107a8f3696ffc2b6155ab8c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/mu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/mu/default.nix b/pkgs/tools/networking/mu/default.nix
index 430607a0c3ba..5ab680f9de38 100644
--- a/pkgs/tools/networking/mu/default.nix
+++ b/pkgs/tools/networking/mu/default.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "mu";
-  version = "1.4.7";
+  version = "1.4.8";
 
   src = fetchFromGitHub {
     owner  = "djcb";
     repo   = "mu";
     rev    = version;
-    sha256 = "0inn720prhgxxc1napzd3xyzqgsvv70gqddsyzaa84h6946iz6v5";
+    sha256 = "1cjiwf3fs8d54p3xq1qlwa01ndjzzpsczpg83gm0qvzis41l4zvm";
   };
 
   postPatch = stdenv.lib.optionalString (batchSize != null) ''
