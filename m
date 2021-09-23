From: "Travis A. Everett" <travis.a.everett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] resholve: 0.6.3 -> 0.6.4
Date: Thu, 23 Sep 2021 23:45:59 +0000
Message-ID: <139253.patch.498643948eac@nixpkgs.nixlore.dev>
In-Reply-To: <139253@nixpkgs.nixlore.dev>
References: <139253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139253/commits/498643948eac01dc645feaec28415ac6bea3ef86
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/resholve/source.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/misc/resholve/source.nix b/pkgs/development/misc/resholve/source.nix
index 94ea89b7784d..222873418667 100644
--- a/pkgs/development/misc/resholve/source.nix
+++ b/pkgs/development/misc/resholve/source.nix
@@ -3,7 +3,7 @@
 }:
 
 rec {
-  version = "0.6.3";
+  version = "0.6.4";
   rSrc =
     # local build -> `make ci`; `make clean` to restore
     # return to remote source
@@ -14,6 +14,6 @@ rec {
         owner = "abathur";
         repo = "resholve";
         rev = "v${version}";
-        hash = "sha256-gkF+l2RB7LPGE1AgiMm+LQSCiMKIntUjz0wcGXKpp4I=";
+        hash = "sha256-Wq9m67xkTs/8FA1XlwNuNXYSpseQdCa/GtgmsMSLtXI=";
       };
 }
