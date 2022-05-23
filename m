From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wallabag: 2.4.3 -> 2.5.0
Date: Mon, 23 May 2022 21:23:41 +0000
Message-ID: <174188.patch.54bd8d1f4da3@nixpkgs.nixlore.dev>
In-Reply-To: <174188@nixpkgs.nixlore.dev>
References: <174188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174188/commits/54bd8d1f4da3ba7fbe27dbf6d48d5b7c11c4650b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wallabag/wallabag/releases/tag/2.5.0
(cherry picked from commit da56374a496b8a77ff7425030f2005fdddae26a3)
---
 pkgs/servers/web-apps/wallabag/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/wallabag/default.nix b/pkgs/servers/web-apps/wallabag/default.nix
index c288df7a11b7..0f47ec0dca6e 100644
--- a/pkgs/servers/web-apps/wallabag/default.nix
+++ b/pkgs/servers/web-apps/wallabag/default.nix
@@ -15,14 +15,15 @@
 
 let
   pname = "wallabag";
-  version = "2.4.3";
+  version = "2.5.0";
 in
 stdenv.mkDerivation {
   inherit pname version;
 
+  # GitHub distribution does not include vendored files
   src = fetchurl {
     url = "https://static.wallabag.org/releases/wallabag-release-${version}.tar.gz";
-    hash = "sha256-u6TflAzxoaxjLhNMv5ua+NPBv4kxGycgz2QXnhtDHTo=";
+    hash = "sha256-fE/4bVwImQ03wrfdrx6AlulO2xU1M2HIaSOGpTAb02E=";
   };
 
   patches = [
