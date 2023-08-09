From: "David Pfahler" <pfahler.david@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] catch2_3 3.3.2 -> 3.4.0
Date: Wed, 09 Aug 2023 07:15:30 +0000
Message-ID: <248096.patch.7001cce82822@nixpkgs.nixlore.dev>
In-Reply-To: <248096@nixpkgs.nixlore.dev>
References: <248096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248096/commits/7001cce82822468d1b3c5afb9e24e8af773a9803
X-GitHub-Login: theShmoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/catch2/3.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/catch2/3.nix b/pkgs/development/libraries/catch2/3.nix
index 72dd4552bf97..039901427242 100644
--- a/pkgs/development/libraries/catch2/3.nix
+++ b/pkgs/development/libraries/catch2/3.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "catch2";
-  version = "3.3.2";
+  version = "3.4.0";
 
   src = fetchFromGitHub {
     owner = "catchorg";
     repo = "Catch2";
     rev = "v${version}";
-    hash = "sha256-t/4iCrzPeDZNNlgibVqx5rhe+d3lXwm1GmBMDDId0VQ=";
+    hash = "sha256-EikouBS3VxcxbHGvab0rQzh2Q7oHam7BbniCv7LfrLs=";
   };
 
   nativeBuildInputs = [
