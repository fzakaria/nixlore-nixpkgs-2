From: "Yevhen Shymotiuk" <yevhenshymotiuk@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.userpath: 1.6.0 -> 1.7.0
Date: Thu, 16 Sep 2021 14:02:45 +0000
Message-ID: <138147.patch.a4178b25dd41@nixpkgs.nixlore.dev>
In-Reply-To: <138147@nixpkgs.nixlore.dev>
References: <138147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138147/commits/a4178b25dd417ba2078d5afae4649c3efe97f9af
X-GitHub-Login: yshym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/userpath/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/userpath/default.nix b/pkgs/development/python-modules/userpath/default.nix
index d619cba0649d..6ce92e9f3b47 100644
--- a/pkgs/development/python-modules/userpath/default.nix
+++ b/pkgs/development/python-modules/userpath/default.nix
@@ -6,11 +6,11 @@
 
 buildPythonPackage rec {
   pname = "userpath";
-  version = "1.6.0";
+  version = "1.7.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256="1xpgdmdvhmmmdlivsqlzx1xvyj0gcnfp0j2ba5izmv3q2k5abfdj";
+    sha256="sha256-3NZsX6mxo8EjYvMJu7W8eZK6yK+G0XtOaxpLFmoRxD8=";
   };
 
   propagatedBuildInputs = [ click ];
