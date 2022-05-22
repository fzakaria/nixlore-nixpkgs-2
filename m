From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.shortuuid: 1.0.8 -> 1.0.9
Date: Sun, 22 May 2022 06:28:21 +0000
Message-ID: <173954.patch.543b1c5fa69e@nixpkgs.nixlore.dev>
In-Reply-To: <173954@nixpkgs.nixlore.dev>
References: <173954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173954/commits/543b1c5fa69e97f4c001e04998268f6ea4992763
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shortuuid/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/shortuuid/default.nix b/pkgs/development/python-modules/shortuuid/default.nix
index 5b7aad436fe1..8cbeb8586ac9 100644
--- a/pkgs/development/python-modules/shortuuid/default.nix
+++ b/pkgs/development/python-modules/shortuuid/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "shortuuid";
-  version = "1.0.8";
+  version = "1.0.9";
 
   disabled = !isPy3k;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "9435e87e5a64f3b92f7110c81f989a3b7bdb9358e22d2359829167da476cfc23";
+    sha256 = "sha256-RZ8S+hrMNP8hOxNxRnwDJRaWRaMe2YniaIcjOa91Y9U=";
   };
 
   checkInputs = [
