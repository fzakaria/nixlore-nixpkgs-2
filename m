From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.omnilogic: 0.4.6 -> 0.4.9
Date: Wed, 06 Jul 2022 23:28:48 +0000
Message-ID: <180413.patch.e6ae0937d986@nixpkgs.nixlore.dev>
In-Reply-To: <180413@nixpkgs.nixlore.dev>
References: <180413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180413/commits/e6ae0937d9860c33972a47324e3178c5b3f1ec8c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/omnilogic/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/omnilogic/default.nix b/pkgs/development/python-modules/omnilogic/default.nix
index daa95fa96450..4f0157188190 100644
--- a/pkgs/development/python-modules/omnilogic/default.nix
+++ b/pkgs/development/python-modules/omnilogic/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "omnilogic";
-  version = "0.4.6";
+  version = "0.4.9";
 
   disabled = pythonOlder "3.4";
 
@@ -17,8 +17,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "djtimca";
     repo = "omnilogic-api";
-    rev = version;
-    hash = "sha256-XyAniuUr/Kt8VfBtovD4kKLG+ehOqE26egEG7j8q9LY=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-U+3FI/2qLuPayURP8V+SGuIQK14FWGOgJtpJnmsmulA=";
   };
 
   propagatedBuildInputs = [
