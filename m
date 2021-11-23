From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nordic: this git revision was released as stable
Date: Tue, 23 Nov 2021 17:59:30 +0000
Message-ID: <147162.patch.689e978e12ad@nixpkgs.nixlore.dev>
In-Reply-To: <147162@nixpkgs.nixlore.dev>
References: <147162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147162/commits/689e978e12ad19bc81572fbaccf355da2d485040
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ddc86424766e0cd18befea3ca56a2be276c7ef1e)
---
 pkgs/data/themes/nordic/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/themes/nordic/default.nix b/pkgs/data/themes/nordic/default.nix
index 31f9ec44ad36..8d41ce5e38df 100644
--- a/pkgs/data/themes/nordic/default.nix
+++ b/pkgs/data/themes/nordic/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   pname = "nordic";
-  version = "unstable-2021-11-19";
+  version = "2.1.0";
 
   srcs = [
     (fetchFromGitHub {
