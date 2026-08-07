From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] kalibrate-hackrf: fix version date
Date: Fri, 07 Aug 2026 01:26:42 +0000
Message-ID: <550063.patch.fe215ace4dba@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/fe215ace4dba5fb05d41c07f4be049607ab3c4b1
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/scateu/kalibrate-hackrf/commit/2492c20822ca6a49dce97967caf394b1d4b2c43e was made at 2016-07-04
---
 pkgs/by-name/ka/kalibrate-hackrf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ka/kalibrate-hackrf/package.nix b/pkgs/by-name/ka/kalibrate-hackrf/package.nix
index fbac3666a101..fb531c70b4a5 100644
--- a/pkgs/by-name/ka/kalibrate-hackrf/package.nix
+++ b/pkgs/by-name/ka/kalibrate-hackrf/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation {
   pname = "kalibrate-hackrf";
-  version = "0-unstable-2016-08-27";
+  version = "0-unstable-2016-07-04";
 
   # There are no tags/releases, so use the latest commit from git master.
   # Currently, the latest commit is from 2016-07-03.
