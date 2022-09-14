From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] fntsample: update ucds-blocks to 15.0.0
Date: Wed, 14 Sep 2022 23:26:16 +0000
Message-ID: <191246.patch.b18e83ed664b@nixpkgs.nixlore.dev>
In-Reply-To: <191246@nixpkgs.nixlore.dev>
References: <191246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191246/commits/b18e83ed664bfb000357a4b1904a6e587d0dc83b
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/fntsample/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/fntsample/default.nix b/pkgs/tools/misc/fntsample/default.nix
index a124d0808415..c9cd9c7bc02e 100644
--- a/pkgs/tools/misc/fntsample/default.nix
+++ b/pkgs/tools/misc/fntsample/default.nix
@@ -17,7 +17,7 @@
 
 let
   ucd-blocks = fetchurl {
-    url = "https://www.unicode.org/Public/14.0.0/ucd/Blocks.txt";
+    url = "https://www.unicode.org/Public/15.0.0/ucd/Blocks.txt";
     hash = "sha256-WYhw3d73s0talykWUoxFav8nZbec1Plkf7WM63Z+fxc=";
   };
 in
