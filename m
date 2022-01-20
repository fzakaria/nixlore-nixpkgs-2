From: "Michael Adler" <therisen06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [21.11] brave: 1.31.91 -> 1.34.80
Date: Thu, 20 Jan 2022 02:40:26 +0000
Message-ID: <155774.patch.6e9abc2363e5@nixpkgs.nixlore.dev>
In-Reply-To: <155774@nixpkgs.nixlore.dev>
References: <155774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155774/commits/6e9abc2363e50242f9529eb80366db395d00393f
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

brave: 1.31.91 -> 1.32.113

(cherry picked from commit e041494ee9342b31a3d19483c57db6ec14aadbf1)

brave: 1.32.113 -> 1.32.115

(cherry picked from commit fd811d24b4e36ecbde7428123dab06b5e2528fc7)

brave: 1.32.115 -> 1.33.106

(cherry picked from commit c3c776954c83dd53d917de9c0fa65268c6146210)

brave: 1.33.106 -> 1.34.80

https://github.com/brave/brave-browser/blob/master/CHANGELOG_DESKTOP.md#13480
(cherry picked from commit b1a677f080e1308ff4104698652f9b5908604461)
---
 pkgs/applications/networking/browsers/brave/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
index a60f9da39bc6..a769d30e500a 100644
--- a/pkgs/applications/networking/browsers/brave/default.nix
+++ b/pkgs/applications/networking/browsers/brave/default.nix
@@ -93,11 +93,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "brave";
-  version = "1.31.91";
+  version = "1.34.80";
 
   src = fetchurl {
     url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser_${version}_amd64.deb";
-    sha256 = "LuzflA96UQehLHUVYdPDTXs+YuFLEkpzTdO2liGrWtE=";
+    sha256 = "2N+dXQGVfm3GsaKKo3EBxLu+cu08OjlrqkgXX9knFys=";
   };
 
   dontConfigure = true;
@@ -174,7 +174,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     homepage = "https://brave.com/";
     description = "Privacy-oriented browser for Desktop and Laptop computers";
-    changelog = "https://github.com/brave/brave-browser/blob/master/CHANGELOG_DESKTOP.md";
+    changelog = "https://github.com/brave/brave-browser/blob/master/CHANGELOG_DESKTOP.md#" + lib.replaceStrings [ "." ] [ "" ] version;
     longDescription = ''
       Brave browser blocks the ads and trackers that slow you down,
       chew up your bandwidth, and invade your privacy. Brave lets you
