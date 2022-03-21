From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/development/python-modules/pyside2/default.nix
Date: Mon, 21 Mar 2022 00:54:13 +0000
Message-ID: <165042.patch.ce9ac71d424c@nixpkgs.nixlore.dev>
In-Reply-To: <165042@nixpkgs.nixlore.dev>
References: <165042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165042/commits/ce9ac71d424c44fce8054e5132ef45c04c8621ab
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyside2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyside2/default.nix b/pkgs/development/python-modules/pyside2/default.nix
index 3b638dcf2980..9a8a7020a08e 100644
--- a/pkgs/development/python-modules/pyside2/default.nix
+++ b/pkgs/development/python-modules/pyside2/default.nix
@@ -1,5 +1,5 @@
 { python, fetchurl, lib, stdenv
-, cmake, ninja, qt5, shiboken2,
+, cmake, ninja, qt5, shiboken2
 , enableQtwebengine ? true
 }:
 
