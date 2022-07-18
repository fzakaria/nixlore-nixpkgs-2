From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/tools/misc/ix/default.nix
Date: Mon, 18 Jul 2022 04:40:18 +0000
Message-ID: <181900.patch.c7202361532e@nixpkgs.nixlore.dev>
In-Reply-To: <181900@nixpkgs.nixlore.dev>
References: <181900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181900/commits/c7202361532ef53b870f740fce9e9b97957b7ebb
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Artturi <Artturin@artturin.com>
---
 pkgs/tools/misc/ix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/ix/default.nix b/pkgs/tools/misc/ix/default.nix
index 87ea0f4e5c87..85a1ca085e14 100644
--- a/pkgs/tools/misc/ix/default.nix
+++ b/pkgs/tools/misc/ix/default.nix
@@ -23,7 +23,7 @@ resholve.mkDerivation {
 
   solutions.default = {
     scripts = [ "bin/ix" ];
-    interpreter = "${lib.getBin bash}/bin/bash";
+    interpreter = "${lib.getExe bash}";
     inputs = [ curl ];
   };
 
