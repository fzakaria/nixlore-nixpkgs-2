From: "lvitaly" <lvitalii@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metals: 0.11.10 -> 0.11.11 https://scalameta.org/metals/blog/2023/03/02/aluminium/
Date: Mon, 13 Mar 2023 01:28:26 +0000
Message-ID: <220929.patch.1f9c5a4aea27@nixpkgs.nixlore.dev>
In-Reply-To: <220929@nixpkgs.nixlore.dev>
References: <220929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220929/commits/1f9c5a4aea27022d0412bce65bb43c293fac1608
X-GitHub-Login: lvitaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/language-servers/metals/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/language-servers/metals/default.nix b/pkgs/development/tools/language-servers/metals/default.nix
index 18856838c581..e0ce822583d9 100644
--- a/pkgs/development/tools/language-servers/metals/default.nix
+++ b/pkgs/development/tools/language-servers/metals/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   pname = "metals";
-  version = "0.11.10";
+  version = "0.11.11";
 
   deps = stdenv.mkDerivation {
     name = "${pname}-deps-${version}";
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     '';
     outputHashMode = "recursive";
     outputHashAlgo = "sha256";
-    outputHash = "sha256-CNLBDsyiEOmMGA9r8eU+3z75VYps21kHnLpB1LYC7W4=";
+    outputHash = "sha256-oz4lrRnpVzc9kN+iJv+mtV/S1wdMKwJBkKpvmWCSwE0=";
   };
 
   nativeBuildInputs = [ makeWrapper setJavaClassPath ];
