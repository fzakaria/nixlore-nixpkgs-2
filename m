From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ldid: openssl_1_1 -> openssl
Date: Tue, 21 Mar 2023 16:20:19 +0000
Message-ID: <222378.patch.99d924f1c345@nixpkgs.nixlore.dev>
In-Reply-To: <222378@nixpkgs.nixlore.dev>
References: <222378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222378/commits/99d924f1c3453e87b833d884e899e159870f2c62
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

does not depend on older openssl
---
 pkgs/development/tools/ldid/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/ldid/default.nix b/pkgs/development/tools/ldid/default.nix
index 6b3b2b9470ac..40cfc1e53ff5 100644
--- a/pkgs/development/tools/ldid/default.nix
+++ b/pkgs/development/tools/ldid/default.nix
@@ -4,7 +4,7 @@
 , fetchgit
 , libplist
 , libxml2
-, openssl_1_1
+, openssl
 , CoreFoundation
 , Security
 }:
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libplist
     libxml2
-    openssl_1_1
+    openssl
   ] ++ lib.optionals stdenv.isDarwin [
     CoreFoundation
     Security
