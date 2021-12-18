From: "Lorenz Leutgeb" <lorenz@leutgeb.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdftk: 3.2.1 -> 3.3.1-19-g9fa7
Date: Sat, 18 Dec 2021 12:40:00 +0000
Message-ID: <151181.patch.f0069cd46cda@nixpkgs.nixlore.dev>
In-Reply-To: <151181@nixpkgs.nixlore.dev>
References: <151181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151181/commits/f0069cd46cdae43fd242c2de7f6a4b405fc0ecb3
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/pdftk/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/typesetting/pdftk/default.nix b/pkgs/tools/typesetting/pdftk/default.nix
index c1f04616729c..5e4ddc0d3c33 100644
--- a/pkgs/tools/typesetting/pdftk/default.nix
+++ b/pkgs/tools/typesetting/pdftk/default.nix
@@ -2,13 +2,13 @@
 
 let
   pname = "pdftk";
-  version = "3.2.1";
+  version = "3.3.1-19-g9fa7";
 
   src = fetchFromGitLab {
     owner = "pdftk-java";
     repo = "pdftk";
-    rev = "v${version}";
-    sha256 = "056db8rjczdfkq7fm3bv5g15y042rc9hb4zh5qccjrdw630vk9y4";
+    rev = "9fa7891f25c5e87fbd9e4b5f2ce8bb39c5cdf785";
+    sha256 = "0a36ha0hl8fnmzr2kdbylh1yr9fw8svigcyk3p2yh0z67rsr0imv";
   };
 
   deps = stdenv.mkDerivation {
@@ -32,7 +32,7 @@ let
 
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
-    outputHash = "0p59myc5m3ds7fh0zdz3n7l7hx6dj8bpyqxzlhdrqybsyxwpw4w3";
+    outputHash = "0gnvhpaacbsgdkfdgfs5xhmyazgygl01jxb7fchimmpc8xxv5h3b";
   };
 
   # Point to our local deps repo
