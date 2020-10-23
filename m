From: "Evan Stoll" <evan.stoll@rjginc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.hydrus: 413 -> 414
Date: Fri, 23 Oct 2020 22:32:19 +0000
Message-ID: <101506.patch.5fc93a2b5153@nixpkgs.nixlore.dev>
In-Reply-To: <101506@nixpkgs.nixlore.dev>
References: <101506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101506/commits/5fc93a2b515377af4ad9e80a056478a295d221df
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/hydrus/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/graphics/hydrus/default.nix b/pkgs/applications/graphics/hydrus/default.nix
index 556e5e30f3a4..f056ac57d6d2 100644
--- a/pkgs/applications/graphics/hydrus/default.nix
+++ b/pkgs/applications/graphics/hydrus/default.nix
@@ -10,14 +10,14 @@
 
 pythonPackages.buildPythonPackage {
   pname = "hydrus";
-  version = "413";
+  version = "414";
   format = "other";
 
   src = fetchFromGitHub {
     owner = "hydrusnetwork";
     repo = "hydrus";
-    rev = "9fbed11bef499e01a6799b298bea7d0967d30430";
-    sha256 = "1dl7qpzmlxl376lzm0chmwvf4nl55wz6fwcsw0ikb33rm8r33gq4";
+    rev = "7c8714d1fcd5b26683048bc5efe32bed23a082ac";
+    sha256 = "0dz8fknd6xzii8gq2mqypl1528fqvb4c5b8drnr34fy191x0hgzc";
   };
 
   nativeBuildInputs = [
