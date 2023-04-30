From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rdkit: 2022.09.5 -> 2023.03.1
Date: Sun, 30 Apr 2023 13:41:58 +0000
Message-ID: <229124.patch.086ebca35c9a@nixpkgs.nixlore.dev>
In-Reply-To: <229124@nixpkgs.nixlore.dev>
References: <229124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229124/commits/086ebca35c9a7fe7082fdb38ccb34310523bbeb1
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rdkit/rdkit/releases/tag/Release_2023_03_1
---
 pkgs/development/python-modules/rdkit/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/rdkit/default.nix b/pkgs/development/python-modules/rdkit/default.nix
index b1ea88bad021..07c18b5463a8 100644
--- a/pkgs/development/python-modules/rdkit/default.nix
+++ b/pkgs/development/python-modules/rdkit/default.nix
@@ -21,8 +21,8 @@ let
     avalon = fetchFromGitHub {
       owner = "rohdebe1";
       repo = "ava-formake";
-      rev = "AvalonToolkit_2.0.2";
-      hash = "sha256-YI39OknHiSyArNGqRKrSVzEJnFc1xJ0W3UcTZrTKeME=";
+      rev = "AvalonToolkit_2.0.4a";
+      hash = "sha256-ZyhrDBBv9XuXe1NY/Djiad86tGIJwCSTrxEMICHgSqk=";
     };
     yaehmop = fetchFromGitHub {
       owner = "greglandrum";
@@ -40,7 +40,7 @@ let
 in
 buildPythonPackage rec {
   pname = "rdkit";
-  version = "2022.09.5";
+  version = "2023.03.1";
   format = "other";
 
   src =
@@ -51,7 +51,7 @@ buildPythonPackage rec {
       owner = pname;
       repo = pname;
       rev = "Release_${versionTag}";
-      hash = "sha256-zsiH4gNCAeXDLjHhDsKwZMkTvVCWG9LwAaEKNOuqV2Q=";
+      hash = "sha256-hiDaPWDAWzALRf3+SAfzghu2K706rcajeZ69tMFplhU=";
     };
 
   unpackPhase = ''
