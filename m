From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rdpgw: 3.0.0 -> 3.1.0
Date: Sun, 13 Dec 2026 13:16:01 +0000
Message-ID: <601847.patch.91c837e7e27e@nixpkgs.nixlore.dev>
In-Reply-To: <601847@nixpkgs.nixlore.dev>
References: <601847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601847/commits/91c837e7e27e52c21745efb228fa7b02d51139dd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213131601.bjnvv6G5RnePVa-yJt1jJbIT83JHqnfDwTHdB-4X6pM@z>

---
 pkgs/by-name/rd/rdpgw/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rd/rdpgw/package.nix b/pkgs/by-name/rd/rdpgw/package.nix
index 9bcb4fe58378..6ebebab0d538 100644
--- a/pkgs/by-name/rd/rdpgw/package.nix
+++ b/pkgs/by-name/rd/rdpgw/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "rdpgw";
-  version = "3.0.0";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "bolkedebruin";
     repo = "rdpgw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-shOv/fJrFGQspK2kyO5yX483trnSjwMjsd0UE6glYAI=";
+    hash = "sha256-oVnrIKwpuT/k0iEPA+Sut3irAFWk73n8C0+JW/QvfIk=";
   };
 
-  vendorHash = "sha256-i2CsuC0X9qoQCwNyvKhiVbbRQ2GCJwpDfVfN7HI4U0A=";
+  vendorHash = "sha256-TFNr6ssHc00EL95hRJbsKpKTfWhW05h1dXtS1hEqB/I=";
 
   nativeBuildInputs = [ pkg-config ];
 
