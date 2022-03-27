From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.immutables: 0.16 -> 0.17
Date: Sun, 27 Mar 2022 11:15:16 +0000
Message-ID: <165934.patch.7700251b8e75@nixpkgs.nixlore.dev>
In-Reply-To: <165934@nixpkgs.nixlore.dev>
References: <165934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165934/commits/7700251b8e75fd87a3eae9b0c0b0d9bb5aa97fe9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/immutables/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/immutables/default.nix b/pkgs/development/python-modules/immutables/default.nix
index 896db29f2c1a..83d6336fe597 100644
--- a/pkgs/development/python-modules/immutables/default.nix
+++ b/pkgs/development/python-modules/immutables/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "immutables";
-  version = "0.16";
+  version = "0.17";
   disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "MagicStack";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1f6nlpvrs41cjrnikx48qd0rlf7d89h6dzlr5zcndzsim7fgsmgz";
+    sha256 = "sha256-4VuB8eTWHD4hEDj11u/talfv38h2BhogSZmEVyUtnko=";
   };
 
   propagatedBuildInputs = [
