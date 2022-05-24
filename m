From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.wtforms: normalize pname
Date: Tue, 24 May 2022 04:06:20 +0000
Message-ID: <174227.patch.9ce5e3220a0e@nixpkgs.nixlore.dev>
In-Reply-To: <174227@nixpkgs.nixlore.dev>
References: <174227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174227/commits/9ce5e3220a0eac911821de3c353dbc6b8253780d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wtforms/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wtforms/default.nix b/pkgs/development/python-modules/wtforms/default.nix
index 95f9d2df65cc..c6a3ecf2088a 100644
--- a/pkgs/development/python-modules/wtforms/default.nix
+++ b/pkgs/development/python-modules/wtforms/default.nix
@@ -9,10 +9,11 @@
 
 buildPythonPackage rec {
   version = "3.0.1";
-  pname = "WTForms";
+  pname = "wtforms";
 
   src = fetchPypi {
-    inherit pname version;
+    pname = "WTForms";
+    inherit version;
     sha256 = "1g654ghavds387hqxmhg9s8x222x89wbq1ggzxbsyn6x2axindbb";
   };
 
