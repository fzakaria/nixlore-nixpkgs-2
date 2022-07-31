From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vmime: 0.9.2 -> 2022-03-26
Date: Sun, 31 Jul 2022 09:55:22 +0000
Message-ID: <184190.patch.d45af719e7c7@nixpkgs.nixlore.dev>
In-Reply-To: <184190@nixpkgs.nixlore.dev>
References: <184190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184190/commits/d45af719e7c7d0afcbde55ce0db89306805888db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vmime/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/vmime/default.nix b/pkgs/development/libraries/vmime/default.nix
index 3f33df66339e..6bda1eda7c6a 100644
--- a/pkgs/development/libraries/vmime/default.nix
+++ b/pkgs/development/libraries/vmime/default.nix
@@ -6,12 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "vmime";
-  version = "0.9.2";
+  # requested a new release here: https://github.com/kisli/vmime/issues/274
+  version = "2022-03-26";
   src = fetchFromGitHub {
     owner = "kisli";
     repo = "vmime";
-    rev = "v${version}";
-    sha256 = "1304n50ny2av8bagjpgz55ag0nd7m313akm9bb73abjn6h5nzacv";
+    rev = "fc69321d5304c73be685c890f3b30528aadcfeaf";
+    sha256 = "sha256-DUcGQcT7hp5Rs2Z5C8wo+3BYwWqED0KrF3h3vgLiiow=";
   };
 
   buildInputs = [ gsasl gnutls zlib libtasn1 libgcrypt gtk3 ];
