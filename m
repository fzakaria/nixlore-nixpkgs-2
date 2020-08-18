From: "Jack Kelly" <jack@jackkelly.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cfn-lint: 0.33.0 -> 0.35.0
Date: Tue, 18 Aug 2020 09:02:36 +0000
Message-ID: <95740.patch.1b0c534ffe3d@nixpkgs.nixlore.dev>
In-Reply-To: <95740@nixpkgs.nixlore.dev>
References: <95740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95740/commits/1b0c534ffe3dfcbc6f75aab98dfa93e8d5dede39
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cfn-lint/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cfn-lint/default.nix b/pkgs/development/python-modules/cfn-lint/default.nix
index 1b940fa2c4e8..d855a74ec485 100644
--- a/pkgs/development/python-modules/cfn-lint/default.nix
+++ b/pkgs/development/python-modules/cfn-lint/default.nix
@@ -18,11 +18,11 @@
 
 buildPythonPackage rec {
   pname = "cfn-lint";
-  version = "0.33.0";
+  version = "0.35.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "b74bb89a3d0da4a744179b07bc186b9fbc4800f929bf635bb6246e80fb91a953";
+    sha256 = "0ibv31jf0z69nvlbx6py2rsiz7ggdqr4rsy23s4jjfhfaa4ks0j2";
   };
 
   propagatedBuildInputs = [
