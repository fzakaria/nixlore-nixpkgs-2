From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python39Packages.pdfminer: 20220506 -> 20220524
Date: Wed, 25 May 2022 06:50:41 +0000
Message-ID: <174426.patch.b1bac2b365ac@nixpkgs.nixlore.dev>
In-Reply-To: <174426@nixpkgs.nixlore.dev>
References: <174426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174426/commits/b1bac2b365acec6a4ff59a6dcc24f7f40f35de11
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pdfminer/pdfminer.six/releases/tag/20220524
---
 pkgs/development/python-modules/pdfminer_six/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pdfminer_six/default.nix b/pkgs/development/python-modules/pdfminer_six/default.nix
index b52106af285b..a2470bf12d69 100644
--- a/pkgs/development/python-modules/pdfminer_six/default.nix
+++ b/pkgs/development/python-modules/pdfminer_six/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "pdfminer_six";
-  version = "20220506";
+  version = "20220524";
 
   disabled = !isPy3k;
 
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "pdfminer";
     repo = "pdfminer.six";
     rev = version;
-    sha256 = "sha256-Lq+ou7+Lmr1H69L8X/vuky+/tXDD3bBBaCysymeRuXA=";
+    sha256 = "sha256-XO9sdHeS/8MgVW0mxbTe2AY5BDfnBSDNzZwLsSKmQh0=";
   };
 
   propagatedBuildInputs = [ charset-normalizer cryptography ];
