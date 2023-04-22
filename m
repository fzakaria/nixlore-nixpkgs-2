From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vault: 1.12.4 -> 1.12.5
Date: Sat, 22 Apr 2023 21:41:32 +0000
Message-ID: <227692.patch.925798c0dab7@nixpkgs.nixlore.dev>
In-Reply-To: <227692@nixpkgs.nixlore.dev>
References: <227692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227692/commits/925798c0dab76d9d7c482a18632026acf18f0ad9
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/vault/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/vault/default.nix b/pkgs/tools/security/vault/default.nix
index ec52b5e680fa..2d1ab6ea8e93 100644
--- a/pkgs/tools/security/vault/default.nix
+++ b/pkgs/tools/security/vault/default.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "vault";
-  version = "1.12.4";
+  version = "1.12.5";
 
   src = fetchFromGitHub {
     owner = "hashicorp";
     repo = "vault";
     rev = "v${version}";
-    sha256 = "sha256-AlNE/sZ/Xa8dXzaGobNWlkYBMX3eGJpODlgVAeo7+CQ=";
+    sha256 = "sha256-r/Z5uyFX+vb4xWAruKOwvsHoB2AvDsboqxvfy7Ad4io=";
   };
 
-  vendorHash = "sha256-TGvjOI8FnjfmKyTVCoB2aes6nWfAeRn1/aaqPvBwwtk=";
+  vendorHash = "sha256-K0cjGmCiBohyqmX9hPTc/FyOkiL/a4M0+BXO8RgwP9g=";
 
   subPackages = [ "." ];
 
