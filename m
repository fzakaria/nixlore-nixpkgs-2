From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunar: 4.20.10 -> 4.20.11
Date: Sun, 13 Dec 2026 02:55:18 +0000
Message-ID: <601646.patch.85ee2bfa2f84@nixpkgs.nixlore.dev>
In-Reply-To: <601646@nixpkgs.nixlore.dev>
References: <601646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601646/commits/85ee2bfa2f842b7f7c07ab39cbc38a8e63f5ca33
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/xfce/thunar/-/compare/thunar-4.20.10...thunar-4.20.11
---
 pkgs/by-name/th/thunar-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/th/thunar-unwrapped/package.nix b/pkgs/by-name/th/thunar-unwrapped/package.nix
index 93e6ba3bd7c7..324dc10a3983 100644
--- a/pkgs/by-name/th/thunar-unwrapped/package.nix
+++ b/pkgs/by-name/th/thunar-unwrapped/package.nix
@@ -30,7 +30,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "thunar";
-  version = "4.20.10";
+  version = "4.20.11";
 
   outputs = [
     "out"
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "xfce";
     repo = "thunar";
     tag = "thunar-${finalAttrs.version}";
-    hash = "sha256-jHS59xc1GVLFePaWsT+aQrHi5nwKRwKwzzin24cRVPk=";
+    hash = "sha256-2UYtExTcfIPqHRqu9JVRJTfkTyDSj1OJdIdq2DFuq6Y=";
   };
 
   nativeBuildInputs = [
