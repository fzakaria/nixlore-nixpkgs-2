From: "Arcade Wise" <l3gacy.b3ta@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] gay: refactor for code review
Date: Mon, 16 Aug 2021 23:41:48 +0000
Message-ID: <134375.patch.701aa3c8f7da@nixpkgs.nixlore.dev>
In-Reply-To: <134375@nixpkgs.nixlore.dev>
References: <134375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134375/commits/701aa3c8f7da13064e4e7f7223a3a5c9264abac4
X-GitHub-Login: l3gacyb3ta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/gay/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/gay/default.nix b/pkgs/tools/misc/gay/default.nix
index c6816ce78d1f..c39a2d44f6bd 100644
--- a/pkgs/tools/misc/gay/default.nix
+++ b/pkgs/tools/misc/gay/default.nix
@@ -13,12 +13,12 @@ buildPythonPackage rec {
 
   meta = with lib; {
     homepage = "https://github.com/ms-jpq/gay";
-    description = "Colour your text / terminal to be more gay.";
+    description = "Colour your text / terminal to be more gay";
     longDescription = ''
       Colour your text / terminal to be more gay.
       Gayer version of lolcat.
     '';
-    license = licenses.publicDomain;
+    license = licenses.mit;
     maintainers = with maintainers; [ l3gacyb3ta ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 89d7a82d7f7c..a0cfba2d8ffd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1547,7 +1547,7 @@ with pkgs;
   fxlinuxprintutil = callPackage ../tools/misc/fxlinuxprintutil { };
 
   gay = callPackage ../tools/misc/gay {
-    inherit (python38Packages) buildPythonPackage fetchPypi;
+    inherit (python3Packages) buildPythonPackage fetchPypi;
   };
 
   genann = callPackage ../development/libraries/genann { };
