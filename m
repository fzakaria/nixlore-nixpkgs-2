From: "Alexandre Iooss" <erdnaxe@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nimPackages.zippy: 0.7.3 -> 0.9.9
Date: Sun, 05 Jun 2022 07:44:33 +0000
Message-ID: <176342.patch.874f433b33e5@nixpkgs.nixlore.dev>
In-Reply-To: <176342@nixpkgs.nixlore.dev>
References: <176342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176342/commits/874f433b33e5146b054d0fcfacaee1398cdae268
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/nim-packages/zippy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/nim-packages/zippy/default.nix b/pkgs/development/nim-packages/zippy/default.nix
index ba27b0858f59..b15caf7e883c 100644
--- a/pkgs/development/nim-packages/zippy/default.nix
+++ b/pkgs/development/nim-packages/zippy/default.nix
@@ -2,7 +2,7 @@
 
 buildNimPackage rec {
   pname = "zippy";
-  version = "0.7.3";
+  version = "0.9.9";
 
   nativeBuildInputs = [ unzip ];
 
@@ -10,7 +10,7 @@ buildNimPackage rec {
     owner = "guzba";
     repo = pname;
     rev = version;
-    hash = "sha256-w64ENRyP3mNTtESSt7CDDxUkjYSfziNVVedkO4HIuJ8=";
+    hash = "sha256-IrZzDPaXy+8KfDn5Mk6WoEx1XPVsRrhCWt53yxtpekY=";
   };
 
   doCheck = true;
