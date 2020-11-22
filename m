From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] super-productivity: 1.10.45 -> 6.1.1
Date: Sun, 22 Nov 2020 12:26:44 +0000
Message-ID: <104592.patch.7a312cd0d62e@nixpkgs.nixlore.dev>
In-Reply-To: <104592@nixpkgs.nixlore.dev>
References: <104592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104592/commits/7a312cd0d62e8ea72d0904832d1d3eefb629f765
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/super-productivity/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/super-productivity/default.nix b/pkgs/applications/networking/super-productivity/default.nix
index 3c4c0f0df3c0..91b79ca9e110 100644
--- a/pkgs/applications/networking/super-productivity/default.nix
+++ b/pkgs/applications/networking/super-productivity/default.nix
@@ -5,7 +5,7 @@
 
 let
 
-  version = "1.10.45";
+  version = "6.1.1";
 
   rpath = stdenv.lib.makeLibraryPath [
     alsaLib
@@ -47,7 +47,7 @@ let
     if stdenv.hostPlatform.system == "x86_64-linux" then
       fetchurl {
         url = "https://github.com/johannesjo/super-productivity/releases/download/v${version}/superProductivity_${version}_amd64.deb";
-        sha256 = "0jfi0lfijnhij9jvkhxgyvq8m1jzaym8n1c7707fv3hjh1h0vxn1";
+        sha256 = "0sv7zy9n2w5ji5k55skj93dr6xcfsml91b8qglrj9p9whnkghg0b";
       }
     else
       throw "super-productivity is not supported on ${stdenv.hostPlatform.system}";
