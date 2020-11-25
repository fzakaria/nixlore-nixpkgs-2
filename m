From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_coqPackages.coq-ext-lib:_0.11.2_=E2=86=92_0.11.3?=
Date: Wed, 25 Nov 2020 06:55:11 +0000
Message-ID: <104868.patch.f437c0433f00@nixpkgs.nixlore.dev>
In-Reply-To: <104868@nixpkgs.nixlore.dev>
References: <104868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104868/commits/f437c0433f00a2116652c12cb093bb362e6f1fc5
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/coq-ext-lib/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/coq-modules/coq-ext-lib/default.nix b/pkgs/development/coq-modules/coq-ext-lib/default.nix
index 7d15f1129362..e0ca52086206 100644
--- a/pkgs/development/coq-modules/coq-ext-lib/default.nix
+++ b/pkgs/development/coq-modules/coq-ext-lib/default.nix
@@ -11,17 +11,18 @@ let
     "0.10.3" = "0795gs2dlr663z826mp63c8h2zfadn541dr8q0fvnvi2z7kfyslb";
     "0.11.1" = "0dmf1p9j8lm0hwaq0af18jxdwg869xi2jm8447zng7krrq3kvkg5";
     "0.11.2" = "0iyka81g26x5n99xic7kqn8vxqjw8rz7vw9rs27iw04lf137vzv6";
+    "0.11.3" = "1w99nzpk72lffxis97k235axss5lmzhy5z3lga2i0si95mbpil42";
   };
 
   default-versions = {
     "8.5" = "0.9.4";
     "8.6" = "0.9.5";
     "8.7" = "0.9.7";
-    "8.8" = "0.11.2";
-    "8.9" = "0.11.2";
-    "8.10" = "0.11.2";
-    "8.11" = "0.11.2";
-    "8.12" = "0.11.2";
+    "8.8" = "0.11.3";
+    "8.9" = "0.11.3";
+    "8.10" = "0.11.3";
+    "8.11" = "0.11.3";
+    "8.12" = "0.11.3";
   };
 
   param = rec {
