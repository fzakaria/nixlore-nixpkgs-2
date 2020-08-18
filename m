From: "Jack Kelly" <jack@jackkelly.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aws-sam-translator: 1.24.0 -> 1.26.0
Date: Tue, 18 Aug 2020 09:02:35 +0000
Message-ID: <95740.patch.a57038801632@nixpkgs.nixlore.dev>
In-Reply-To: <95740@nixpkgs.nixlore.dev>
References: <95740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95740/commits/a5703880163227c424ea307392b5b1437403df16
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/aws-sam-translator/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aws-sam-translator/default.nix b/pkgs/development/python-modules/aws-sam-translator/default.nix
index a9b8834be260..2a6624e01d13 100644
--- a/pkgs/development/python-modules/aws-sam-translator/default.nix
+++ b/pkgs/development/python-modules/aws-sam-translator/default.nix
@@ -10,11 +10,11 @@
 
 buildPythonPackage rec {
   pname = "aws-sam-translator";
-  version = "1.24.0";
+  version = "1.26.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "f6b67545a87ec1e276bd5bf06abcc84332c4eb9dfa2fd415113e07a908fe55bb";
+    sha256 = "0439x8cir7isq6wlvbr59an3kwfh7bffz73v8pl6fnblibjdhgqs";
   };
 
   # Tests are not included in the PyPI package
