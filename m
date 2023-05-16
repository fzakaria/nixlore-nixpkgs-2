From: "nat-418" <93013864+nat-418@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/libraries/tcl-fcgi/default.nix
Date: Tue, 16 May 2023 10:32:56 +0000
Message-ID: <232208.patch.84df5962f71a@nixpkgs.nixlore.dev>
In-Reply-To: <232208@nixpkgs.nixlore.dev>
References: <232208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232208/commits/84df5962f71ac94fddb3d876a37a3983e4f0ed4c
X-GitHub-Login: nat-418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/libraries/tcl-fcgi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/tcl-fcgi/default.nix b/pkgs/development/libraries/tcl-fcgi/default.nix
index b005d4c532fc..5451c5186a4e 100644
--- a/pkgs/development/libraries/tcl-fcgi/default.nix
+++ b/pkgs/development/libraries/tcl-fcgi/default.nix
@@ -7,7 +7,7 @@ tcl.mkTclDerivation rec {
   src = fetchFromGitHub {
     owner = "mpcjanssen";
     repo = "tcl-fcgi";
-    rev = "62452db";
+    rev = "62452dbf3177ba9458fbb42457834ca77bdf5a82";
     sha256 = "sha256-RLuV4ARmGWCJTmhs7DbMWENQGj3d5ZXWb821WrgG0qA=";
   };
 
