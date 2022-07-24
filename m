From: "Raghav Sood" <r@raghavsood.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miniscript: unstable-2020-12-01 -> unstable-2022-07-19
Date: Sun, 24 Jul 2022 10:35:09 +0000
Message-ID: <182683.patch.997c1258bc25@nixpkgs.nixlore.dev>
In-Reply-To: <182683@nixpkgs.nixlore.dev>
References: <182683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182683/commits/997c1258bc25589fe4c87b6099bbd3fbf62fc8cf
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/miniscript/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/blockchains/miniscript/default.nix b/pkgs/applications/blockchains/miniscript/default.nix
index 0520101c4cc7..5d8e887209a4 100644
--- a/pkgs/applications/blockchains/miniscript/default.nix
+++ b/pkgs/applications/blockchains/miniscript/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "miniscript";
-  version = "unstable-2020-12-01";
+  version = "unstable-2022-07-19";
 
   src = fetchFromGitHub {
     owner = "sipa";
     repo = pname;
-    rev = "02682a398a35b410571b10cde7f39837141ddad6";
-    sha256 = "079jz4g88cfzfm9a6ykby9haxwcs033c1288mgr8cl2hw4qd2sjl";
+    rev = "ca675488c4aa9605f6ae70c0e68a148a6fb277b4";
+    sha256 = "sha256-kzLIJ0os6UnC0RPEybfw6wGrZpgmRCgj3zifmZjieoU=";
   };
 
   installPhase = ''
