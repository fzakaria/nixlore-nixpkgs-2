From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/office/qownnotes/default.nix
Date: Fri, 27 Aug 2021 18:00:47 +0000
Message-ID: <135941.patch.535609a15b57@nixpkgs.nixlore.dev>
In-Reply-To: <135941@nixpkgs.nixlore.dev>
References: <135941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135941/commits/535609a15b57ee65cdbe97e8328d68022a182659
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/qownnotes/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/office/qownnotes/default.nix b/pkgs/applications/office/qownnotes/default.nix
index c68042f074e7..c0d1c8a2a4e5 100644
--- a/pkgs/applications/office/qownnotes/default.nix
+++ b/pkgs/applications/office/qownnotes/default.nix
@@ -1,7 +1,6 @@
-{ mkDerivation, lib, stdenv, fetchurl,
-qmake, qttools, qtbase, qtsvg, qtdeclarative, qtxmlpatterns, qtwebsockets,
-qtx11extras,
-qtwayland
+{ mkDerivation, lib, stdenv, fetchurl
+, qmake, qttools, qtbase, qtsvg, qtdeclarative, qtxmlpatterns, qtwebsockets
+, qtx11extras, qtwayland
 }:
 
 mkDerivation rec {
