From: "Dixon Sean Low Yan Feng" <dixonseanlow@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] material-design-icons: 7.0.96 -> 7.1.96
Date: Fri, 20 Jan 2023 05:49:45 +0000
Message-ID: <211720.patch.a5bcee65171c@nixpkgs.nixlore.dev>
In-Reply-To: <211720@nixpkgs.nixlore.dev>
References: <211720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211720/commits/a5bcee65171cf1f9b77ab9857cb6c14cdf98cc9a
X-GitHub-Login: dixslyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/material-design-icons/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/material-design-icons/default.nix b/pkgs/data/fonts/material-design-icons/default.nix
index 43a5a890fd02..c5b8ba00e95d 100644
--- a/pkgs/data/fonts/material-design-icons/default.nix
+++ b/pkgs/data/fonts/material-design-icons/default.nix
@@ -2,7 +2,7 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "material-design-icons";
-  version = "7.0.96";
+  version = "7.1.96";
 
   dontBuild = true;
 
@@ -10,7 +10,7 @@ stdenvNoCC.mkDerivation rec {
     owner = "Templarian";
     repo = "MaterialDesign-Webfont";
     rev = "v${version}";
-    sha256 = "sha256-d4weq1V8Pk0xJxzTVaiyMhkMHvrH3SBkUzRQT3w7n0U=";
+    sha256 = "sha256-qS7zJQkd0Q5wYLgYXa63fD3Qi2T5JWD6vXW2FoFzZxo=";
     sparseCheckout = [ "fonts" ];
   };
 
