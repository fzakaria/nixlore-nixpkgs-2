From: "Daniel Poelzleithner" <github@poelzi.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/libraries/qt-5/modules/qtbase.nix
Date: Tue, 12 Jan 2021 23:24:07 +0000
Message-ID: <109239.patch.0c0d5a2dc411@nixpkgs.nixlore.dev>
In-Reply-To: <109239@nixpkgs.nixlore.dev>
References: <109239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109239/commits/0c0d5a2dc411ad7b393b81bda2ad5a54d32d62e8
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/libraries/qt-5/modules/qtbase.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index a24d75fdcd58..dfb194c2a00e 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -162,6 +162,7 @@ stdenv.mkDerivation {
   qtQmlPrefix = "lib/qt-${qtCompatVersion}/qml";
   qtDocPrefix = "share/doc/qt-${qtCompatVersion}";
 
+  # don't strip away debugging symbols when build with developerBuild
   dontStrip = developerBuild;
 
   setOutputFlags = false;
