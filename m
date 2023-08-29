From: "Neil Skinner" <reqpro@requaos.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipu6-drivers: unstable-2023-06-02 -> unstable-2023-08-28
Date: Tue, 29 Aug 2023 22:21:05 +0000
Message-ID: <252221.patch.035b4040b58b@nixpkgs.nixlore.dev>
In-Reply-To: <252221@nixpkgs.nixlore.dev>
References: <252221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252221/commits/035b4040b58b758e7b0245570fbe75d0765f5831
X-GitHub-Login: requaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ipu6-drivers/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/ipu6-drivers/default.nix b/pkgs/os-specific/linux/ipu6-drivers/default.nix
index 2c32152716062..bc85ffd9aa32c 100644
--- a/pkgs/os-specific/linux/ipu6-drivers/default.nix
+++ b/pkgs/os-specific/linux/ipu6-drivers/default.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation {
   pname = "ipu6-drivers";
-  version = "unstable-2023-06-02";
+  version = "unstable-2023-08-28";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "ipu6-drivers";
-    rev = "8e410803b5d31c2c5bf32961f786d205ba6acc5d";
-    hash = "sha256-6GiDSGqVBTQrVMd+Rz/Lckvec+mtbuQ1w/ymC4Cie4I=";
+    rev = "7c3d6ab1e9e234563a0af51286b0a8d60445f2a3";
+    hash = "sha256-D782v6hIqAl2EO1+zKeakURD3UGVP3c7p3ba/61yfW4=";
   };
 
   postPatch = ''
