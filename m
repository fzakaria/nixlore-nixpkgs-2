From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] python38Packages.vyper: 0.2.16 -> 0.3.0
Date: Thu, 28 Oct 2021 13:36:59 +0000
Message-ID: <143381.patch.8201f9bb6975@nixpkgs.nixlore.dev>
In-Reply-To: <143381@nixpkgs.nixlore.dev>
References: <143381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143381/commits/8201f9bb697596394bf604056cfd6cacf0091003
X-GitHub-Login: ZJvandeWeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e47dd11f4ae5c2d089cb32618e019eb67a5469ef)
---
 pkgs/development/compilers/vyper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/vyper/default.nix b/pkgs/development/compilers/vyper/default.nix
index 8376b3a5cf02..ea38f34cb2fc 100644
--- a/pkgs/development/compilers/vyper/default.nix
+++ b/pkgs/development/compilers/vyper/default.nix
@@ -14,11 +14,11 @@ in
 
 buildPythonPackage rec {
   pname = "vyper";
-  version = "0.2.16";
+  version = "0.3.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "6cf347440716964012d46686faefc9c689f01872f19736287a63aa8652ac3ddd";
+    sha256 = "3e50cd802696ea3f5e6ab1bf4c9a90a39c332591d416c99f3d2fa93d7d7ba394";
   };
 
   nativeBuildInputs = [ pytestrunner ];
