From: "Samyak S Sarnayak" <samyak201@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toipe: 0.3.1 -> 0.4.0
Date: Mon, 11 Apr 2022 11:09:01 +0000
Message-ID: <168263.patch.ef5a14b6ad54@nixpkgs.nixlore.dev>
In-Reply-To: <168263@nixpkgs.nixlore.dev>
References: <168263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168263/commits/ef5a14b6ad54bc3508599e04b54580514871fbda
X-GitHub-Login: Samyak2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/Samyak2/toipe/releases/tag/v0.4.0
---
 pkgs/applications/misc/toipe/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/toipe/default.nix b/pkgs/applications/misc/toipe/default.nix
index e9cd39162caf..ca842ff6db00 100644
--- a/pkgs/applications/misc/toipe/default.nix
+++ b/pkgs/applications/misc/toipe/default.nix
@@ -2,14 +2,14 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "toipe";
-  version = "0.3.1";
+  version = "0.4.0";
 
   src = fetchCrate {
     inherit pname version;
-    sha256 = "sha256-/vO5ABMldw3soh7mscjhN5TAZOcs+iMTaMxcdMmV0Xo=";
+    sha256 = "sha256-lAvFCvNm55SjRmrhIkMBiM0nSlAG+jUEKLlLaGs1RkY=";
   };
 
-  cargoSha256 = "sha256-AsRQ8kvDy1cH4/kaFAoU7en3dzDiG1T+O+4r6PKa0hM=";
+  cargoSha256 = "sha256-WmWH/x69H17uHQEB0+GRUtApJnSEkoeFLLweP8NoBrk=";
 
   meta = with lib; {
     description = "Trusty terminal typing tester";
