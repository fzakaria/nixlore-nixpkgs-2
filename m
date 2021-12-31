From: "nixpkgs-upkeep-bot" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.matplotlib: 3.5.1 -> 3.5.1
Date: Fri, 31 Dec 2021 12:09:56 +0000
Message-ID: <152922.patch.fbc2135eba68@nixpkgs.nixlore.dev>
In-Reply-To: <152922@nixpkgs.nixlore.dev>
References: <152922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152922/commits/fbc2135eba68b0d1bec3612c4a944a33d62be771
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/matplotlib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
index cc118d9f0ab0..1243cd9f49c1 100644
--- a/pkgs/development/python-modules/matplotlib/default.nix
+++ b/pkgs/development/python-modules/matplotlib/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "b2e9810e09c3a47b73ce9cab5a72243a1258f61e7900969097a817232246ce1c";
+    sha256 = "076f8qi265x8jy89c03r3vv5h4is4ir5mawwrrrpp96314783sdj";
   };
 
   XDG_RUNTIME_DIR = "/tmp";
