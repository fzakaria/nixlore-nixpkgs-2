From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chopchop: use sri hash
Date: Sun, 27 Aug 2023 14:40:52 +0000
Message-ID: <251784.patch.b5e8997e3b05@nixpkgs.nixlore.dev>
In-Reply-To: <251784@nixpkgs.nixlore.dev>
References: <251784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251784/commits/b5e8997e3b0549dab177148b3886697d2aaa6208
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/chopchop/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/chopchop/default.nix b/pkgs/tools/security/chopchop/default.nix
index 10ac9e7f4a770..fc7bd0326fd46 100644
--- a/pkgs/tools/security/chopchop/default.nix
+++ b/pkgs/tools/security/chopchop/default.nix
@@ -11,10 +11,10 @@ buildGoModule rec {
     owner = "michelin";
     repo = "ChopChop";
     rev = "v${version}";
-    sha256 = "qSBQdcS6d0tctSHRbkY4T7s6Zj7xI2abaPUvNKh1M2E=";
+    hash = "sha256-qSBQdcS6d0tctSHRbkY4T7s6Zj7xI2abaPUvNKh1M2E=";
   };
 
-  vendorSha256 = "UxWARWOFp8AYKEdiJwRZNwFrphgMTJSZjnvktTNOsgU=";
+  vendorHash = "sha256-UxWARWOFp8AYKEdiJwRZNwFrphgMTJSZjnvktTNOsgU=";
 
   meta = with lib; {
     description = "CLI to search for sensitive services/files/folders";
