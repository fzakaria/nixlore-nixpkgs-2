From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slingshot: 0.2.3 -> 0.3.0
Date: Sun, 03 Sep 2023 19:38:51 +0000
Message-ID: <253168.patch.a86bf765a992@nixpkgs.nixlore.dev>
In-Reply-To: <253168@nixpkgs.nixlore.dev>
References: <253168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253168/commits/a86bf765a99243a47f8f7af2932c148527f262d9
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/caio-ishikawa/slingshot/compare/v0.2.3...v0.3.0

Changelog: https://github.com/caio-ishikawa/slingshot/releases/tag/v0.3.0
---
 pkgs/tools/misc/slingshot/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/slingshot/default.nix b/pkgs/tools/misc/slingshot/default.nix
index 48ea7f24c040d..1cf9fe854c3d2 100644
--- a/pkgs/tools/misc/slingshot/default.nix
+++ b/pkgs/tools/misc/slingshot/default.nix
@@ -5,16 +5,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "slingshot";
-  version = "0.2.3";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "caio-ishikawa";
     repo = "slingshot";
     rev = "v${version}";
-    hash = "sha256-PbcpvSBYoRs8TMkbbQjG284BWr+PSaTStPOg4a1GIrw=";
+    hash = "sha256-XI6uf54sEJ0htfY43aF8/X1/OF9m6peHUGDS+2nK3xA=";
   };
 
-  cargoHash = "sha256-Y0H88paBe2yyUyTdwxXO58YFDdH04kK+nHvi1qyYVF0=";
+  cargoHash = "sha256-NZyO6oXmgTUszp2Vc9iVAnCvM78/BJ8IfpeTrsOMvlo=";
 
   meta = with lib; {
     description = "Lightweight command line tool to quickly navigate across folders";
