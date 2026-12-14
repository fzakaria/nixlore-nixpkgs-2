From: "Dmitry Alekhine" <dmfr2021y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] optee-client: 4.7.0 -> 4.11.0
Date: Mon, 14 Dec 2026 00:27:34 +0000
Message-ID: <602133.patch.61a1af5231c9@nixpkgs.nixlore.dev>
In-Reply-To: <602133@nixpkgs.nixlore.dev>
References: <602133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602133/commits/61a1af5231c9d71d83e94edff0b4951b3602d5d5
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Dmitry Alekhine <dmfr2021y@gmail.com>
---
 pkgs/by-name/op/optee-client/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/optee-client/package.nix b/pkgs/by-name/op/optee-client/package.nix
index a693484b37e3..fe1340f502fa 100644
--- a/pkgs/by-name/op/optee-client/package.nix
+++ b/pkgs/by-name/op/optee-client/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "optee-client";
-  version = "4.7.0";
+  version = "4.11.0";
 
   src = fetchFromGitHub {
     owner = "OP-TEE";
     repo = "optee_client";
     rev = finalAttrs.version;
-    hash = "sha256-MZPT3GbAInFGL0OZH1aCDTdmd95LsI8RmpbtPE0fp4s=";
+    hash = "sha256-lHn7gOvFU7ZF7IjouVLaGrAN2h0f6imCJiMTDO6y0/Y=";
   };
 
   outputs = [
@@ -62,7 +62,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/OP-TEE/optee_client";
     changelog = "https://github.com/OP-TEE/optee_client/releases/tag/${finalAttrs.version}";
     license = lib.licenses.bsd2;
-    maintainers = [ lib.maintainers.jmbaur ];
+    maintainers = [
+      lib.maintainers.jmbaur
+      lib.maintainers.dmfrpro
+    ];
     platforms = [
       "aarch64-linux"
       "armv7l-linux"
