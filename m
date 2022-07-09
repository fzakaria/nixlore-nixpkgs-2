From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mlkit: 4.5.9 -> 4.6.1
Date: Sat, 09 Jul 2022 17:11:46 +0000
Message-ID: <180876.patch.1ba6a578875c@nixpkgs.nixlore.dev>
In-Reply-To: <180876@nixpkgs.nixlore.dev>
References: <180876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180876/commits/1ba6a578875c12578b3a30980c3e678eeae0b7c1
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/mlkit/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/mlkit/default.nix b/pkgs/development/compilers/mlkit/default.nix
index 04e9e8a1630e..eb2866629721 100644
--- a/pkgs/development/compilers/mlkit/default.nix
+++ b/pkgs/development/compilers/mlkit/default.nix
@@ -2,18 +2,18 @@
 
 stdenv.mkDerivation rec {
   pname = "mlkit";
-  version = "4.5.9";
+  version = "4.6.1";
 
   src = fetchFromGitHub {
     owner = "melsman";
     repo = "mlkit";
     rev = "v${version}";
-    sha256 = "sha256-b+iPuGB82a0r0zl49+RbalxR6OpFNXOxZgubzKE+2M4=";
+    sha256 = "sha256-04G9G14fhEh8wwgqHwUR+sbYU3zaZcFV0q5SoAKcyjY=";
   };
 
   nativeBuildInputs = [ autoreconfHook mlton ];
 
-  buildFlags = ["mlkit" "mlkit_libs"];
+  buildFlags = [ "mlkit" "mlkit_libs" ];
 
   meta = with lib; {
     description = "Standard ML Compiler and Toolkit";
