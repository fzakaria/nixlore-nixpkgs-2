From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] python314Packages.yaswfp: fix version date
Date: Fri, 07 Aug 2026 01:27:16 +0000
Message-ID: <550063.patch.20bd208d0166@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/20bd208d01666353f1bcdce955f9961e8d1dcbbe
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/facundobatista/yaswfp/commit/2a2cc6ca4c0b4d52bd2e658fb5f80fdc0db4924c was made at 2014-09-25
---
 pkgs/development/python-modules/yaswfp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/yaswfp/default.nix b/pkgs/development/python-modules/yaswfp/default.nix
index 6d0b1f447c34..562cd6103880 100644
--- a/pkgs/development/python-modules/yaswfp/default.nix
+++ b/pkgs/development/python-modules/yaswfp/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "yaswfp";
-  version = "0.9.3-unstable-2014-09-11";
+  version = "0.9.3-unstable-2014-09-25";
   pyproject = true;
 
   __structuredAttrs = true;
