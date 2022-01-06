From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python38Packages.pysimplegui: 4.55.1 -> 4.56.0
Date: Thu, 06 Jan 2022 02:49:17 +0000
Message-ID: <153676.patch.6f6a0cff8a19@nixpkgs.nixlore.dev>
In-Reply-To: <153676@nixpkgs.nixlore.dev>
References: <153676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153676/commits/6f6a0cff8a193a53a927778ea5c8246ae749e38a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysimplegui/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysimplegui/default.nix b/pkgs/development/python-modules/pysimplegui/default.nix
index 9542ffe1b3bb..5d51e2f65800 100644
--- a/pkgs/development/python-modules/pysimplegui/default.nix
+++ b/pkgs/development/python-modules/pysimplegui/default.nix
@@ -5,11 +5,11 @@
 }:
 buildPythonPackage rec {
   pname = "PySimpleGUI";
-  version = "4.55.1";
+  version = "4.56.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-nUDAoMK0w9Luk1hU5I1yT1CK5oEj9LrIByYS3Z5wfew=";
+    sha256 = "1a13a19282f92626cc6a823cbe9f4aa08aa558870f03441a1c4e8b6cef27c9d5";
   };
 
   pythonImportsCheck = [ "PySimpleGUI" ];
