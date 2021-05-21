From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add prefix 'unstable' to the version attrib
Date: Fri, 21 May 2021 21:25:47 +0000
Message-ID: <123928.patch.5a4401044d9a@nixpkgs.nixlore.dev>
In-Reply-To: <123928@nixpkgs.nixlore.dev>
References: <123928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123928/commits/5a4401044d9afb73b7ef26ee354817f6bd219d28
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/data/themes/nordic/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/themes/nordic/default.nix b/pkgs/data/themes/nordic/default.nix
index c03de9e0c3b5..dcda14977a7f 100644
--- a/pkgs/data/themes/nordic/default.nix
+++ b/pkgs/data/themes/nordic/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   pname = "nordic";
-  version = "2021-05-21";
+  version = "unstable-2021-05-21";
 
   srcs = [
     (fetchFromGitHub {
