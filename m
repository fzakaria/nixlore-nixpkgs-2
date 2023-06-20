From: "Ruud van Asseldonk" <dev@veniogames.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libressl_3_6: 3.6.2 -> 3.6.3
Date: Tue, 20 Jun 2023 21:18:08 +0000
Message-ID: <238831.patch.5d42de4b2d2c@nixpkgs.nixlore.dev>
In-Reply-To: <238831@nixpkgs.nixlore.dev>
References: <238831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238831/commits/5d42de4b2d2cefebdb01a61077f251f04f524c48
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libressl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libressl/default.nix b/pkgs/development/libraries/libressl/default.nix
index c4f75f45950f..67bc9ca628e2 100644
--- a/pkgs/development/libraries/libressl/default.nix
+++ b/pkgs/development/libraries/libressl/default.nix
@@ -108,8 +108,8 @@ in {
   };
 
   libressl_3_6 = generic {
-    version = "3.6.2";
-    hash = "sha256-S+gP/wc3Rs9QtKjlur4nlayumMaxMqngJRm0Rd+/0DM=";
+    version = "3.6.3";
+    hash = "sha256-h7G7426e7I0K5fBMg9NrLFsOWBeEx+sIFwJe0p6t6jc=";
   };
 
   libressl_3_7 = generic {
