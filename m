From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "openssl: 1.1.1q -> 1.1.1r"
Date: Thu, 13 Oct 2022 16:12:25 +0000
Message-ID: <195828.patch.b30d687dd063@nixpkgs.nixlore.dev>
In-Reply-To: <195828@nixpkgs.nixlore.dev>
References: <195828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195828/commits/b30d687dd063b7b9737bedcdd45b3e3ee820fe9a
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 0bf7095945924617004e34f83c38849eb360b186.

https://mta.openssl.org/pipermail/openssl-announce/2022-October/000237.html
---
 pkgs/development/libraries/openssl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 689f74ee5c51..af1250af7807 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -213,8 +213,8 @@ in {
 
 
   openssl_1_1 = common rec {
-    version = "1.1.1r";
-    hash = "sha256-44k1KuPVrk04WXv4pU8dy2+zyLUPT+WKlLsb9/hdgqA=";
+    version = "1.1.1q";
+    hash = "sha256-15Oc5hQCnN/wtsIPDi5XAxWKSJpyslB7i9Ub+Mj9EMo=";
     patches = [
       ./1.1/nix-ssl-cert-file.patch
 
