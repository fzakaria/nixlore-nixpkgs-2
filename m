From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] python3Packages.testpath: fix source
Date: Thu, 17 Jun 2021 00:57:50 +0000
Message-ID: <127151.patch.b213244df945@nixpkgs.nixlore.dev>
In-Reply-To: <127151@nixpkgs.nixlore.dev>
References: <127151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127151/commits/b213244df94553c9bb9ccc7fba63ee9ade194250
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/testpath/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/testpath/default.nix b/pkgs/development/python-modules/testpath/default.nix
index 14528f21edfe..8d46a1e297c4 100644
--- a/pkgs/development/python-modules/testpath/default.nix
+++ b/pkgs/development/python-modules/testpath/default.nix
@@ -6,11 +6,10 @@
 buildPythonPackage rec {
   pname = "testpath";
   version = "0.5.0";
-  format = "wheel";
 
   src = fetchPypi {
-    inherit pname version format;
-    sha256 = "8044f9a0bab6567fc644a3593164e872543bb44225b0e24846e2c89237937589";
+    inherit pname version;
+    sha256 = "05z4s4d5i1ja16hiv4jhqv63fvg1a4vw77s0ay1sw11hrl5pmkqs";
   };
 
   meta = with lib; {
