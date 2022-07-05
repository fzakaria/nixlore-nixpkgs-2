From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] puddletag: 2.1.1 -> 2.2.0
Date: Tue, 05 Jul 2022 09:20:46 +0000
Message-ID: <180210.patch.7d08f077f302@nixpkgs.nixlore.dev>
In-Reply-To: <180210@nixpkgs.nixlore.dev>
References: <180210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180210/commits/7d08f077f302fb36a253504ae0639c55a3ddd2b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/puddletag/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/puddletag/default.nix b/pkgs/applications/audio/puddletag/default.nix
index 936fb2f54eca..7af273564293 100644
--- a/pkgs/applications/audio/puddletag/default.nix
+++ b/pkgs/applications/audio/puddletag/default.nix
@@ -25,13 +25,13 @@ let
 in
 python3Packages.buildPythonApplication rec {
   pname = "puddletag";
-  version = "2.1.1";
+  version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "puddletag";
     repo = "puddletag";
-    rev = version;
-    hash = "sha256-eilETaFvvPMopIbccV1uLbpD55kHX9KGTCcGVXaHPgM=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-KaFfpOWI9u2ZC/3kuCLneWOOKSmAaIuHPFHptkKMH/g=";
   };
 
   postPatch = ''
