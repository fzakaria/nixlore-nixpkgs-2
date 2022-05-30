From: "farwyler" <1705805+farwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vaultwarden-vault: 2.27.0 -> 2.28.1
Date: Mon, 30 May 2022 12:46:07 +0000
Message-ID: <175475.patch.9417c7045771@nixpkgs.nixlore.dev>
In-Reply-To: <175475@nixpkgs.nixlore.dev>
References: <175475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175475/commits/9417c7045771d07e11ce46d966a3b1fe2253b6e2
X-GitHub-Login: farwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/vaultwarden/vault.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/vaultwarden/vault.nix b/pkgs/tools/security/vaultwarden/vault.nix
index f37fbe12f1c6..48316a8b7c18 100644
--- a/pkgs/tools/security/vaultwarden/vault.nix
+++ b/pkgs/tools/security/vaultwarden/vault.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "vaultwarden-vault";
-  version = "2.27.0";
+  version = "2.28.1";
 
   src = fetchurl {
     url = "https://github.com/dani-garcia/bw_web_builds/releases/download/v${version}/bw_web_v${version}.tar.gz";
-    sha256 = "sha256-r4z45gjVB+RMZM0IE/ec0yf+rt4YDz5IpZEz5FlQSds=";
+    sha256 = "sha256-xHf+lIoHRp5wkmwZSs4MfRmIKI0Yy3mf6/Ot8qvpLCQ=";
   };
 
   buildCommand = ''
