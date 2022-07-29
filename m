From: "Luc Perkins" <lucperkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] materialize: remove designation materialize: remove designation as broken
Date: Fri, 29 Jul 2022 11:18:13 +0000
Message-ID: <183639.patch.60cf5957c5a1@nixpkgs.nixlore.dev>
In-Reply-To: <183639@nixpkgs.nixlore.dev>
References: <183639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183639/commits/60cf5957c5a13bcba67eefbd00201ae3b516118c
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/materialize/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/sql/materialize/default.nix b/pkgs/servers/sql/materialize/default.nix
index 9dcfb8fe3e5c..04d4b84eac67 100644
--- a/pkgs/servers/sql/materialize/default.nix
+++ b/pkgs/servers/sql/materialize/default.nix
@@ -91,7 +91,6 @@ rustPlatform.buildRustPackage rec {
     homepage    = "https://materialize.com";
     description = "A streaming SQL materialized view engine for real-time applications";
     license     = licenses.bsl11;
-    platforms   = [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" ];
     maintainers = [ maintainers.petrosagg ];
   };
 }
