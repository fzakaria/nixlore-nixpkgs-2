From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libksba: 1.6.0 -> 1.6.1
Date: Wed, 21 Sep 2022 08:52:42 +0000
Message-ID: <192215.patch.e36d5932a0d4@nixpkgs.nixlore.dev>
In-Reply-To: <192215@nixpkgs.nixlore.dev>
References: <192215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192215/commits/e36d5932a0d40784e3c5bc57a045b7fafdf04788
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libksba/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libksba/default.nix b/pkgs/development/libraries/libksba/default.nix
index e6fb5162b7a6..55b8813b0002 100644
--- a/pkgs/development/libraries/libksba/default.nix
+++ b/pkgs/development/libraries/libksba/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "libksba";
-  version = "1.6.0";
+  version = "1.6.1";
 
   src = fetchurl {
     url = "mirror://gnupg/libksba/libksba-${version}.tar.bz2";
-    sha256 = "sha256-2taD5vLZFdiAqkvtXOqaEVaQuJNbeKG74BZpGJMHpIs=";
+    sha256 = "sha256-QHUIZMPKEfoIMyJ5ONtmA2YfbBo8wmdIXoH6FAzG6gQ=";
   };
 
   outputs = [ "out" "dev" "info" ];
