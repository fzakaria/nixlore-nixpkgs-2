From: "tilcreator" <tilcreator@tc-j.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pixcat: add pythonImportsCheck
Date: Thu, 03 Mar 2022 02:15:01 +0000
Message-ID: <162556.patch.c41cd4c1e55a@nixpkgs.nixlore.dev>
In-Reply-To: <162556@nixpkgs.nixlore.dev>
References: <162556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162556/commits/c41cd4c1e55a758f7ba15c8a1a140d569723ede1
X-GitHub-Login: TilCreator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pixcat/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pixcat/default.nix b/pkgs/development/python-modules/pixcat/default.nix
index b2391dce07ec..026685cd6341 100644
--- a/pkgs/development/python-modules/pixcat/default.nix
+++ b/pkgs/development/python-modules/pixcat/default.nix
@@ -27,6 +27,8 @@ buildPythonPackage rec {
     requests
   ];
 
+  pythonImportsCheck = [ "pixcat" ];
+
   meta = with lib; {
     description = "Display images on a kitty terminal with optional resizing";
     homepage = "https://github.com/mirukan/pixcat";
