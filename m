From: =?utf-8?q?Tom_Houl=C3=A9?= <tom@tomhoule.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] backblaze-b2: 3.5.0 -> 3.6.0
Date: Tue, 20 Sep 2022 07:01:33 +0000
Message-ID: <192022.patch.ac26942de9bf@nixpkgs.nixlore.dev>
In-Reply-To: <192022@nixpkgs.nixlore.dev>
References: <192022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192022/commits/ac26942de9bfef53ef606c005a2b0ef544fdd607
X-GitHub-Login: tomhoule
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/backblaze-b2/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/backblaze-b2/default.nix b/pkgs/development/tools/backblaze-b2/default.nix
index f8065c4f7b70..78224176e5a0 100644
--- a/pkgs/development/tools/backblaze-b2/default.nix
+++ b/pkgs/development/tools/backblaze-b2/default.nix
@@ -2,12 +2,12 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "backblaze-b2";
-  version = "3.5.0";
+  version = "3.6.0";
 
   src = python3Packages.fetchPypi {
     inherit version;
     pname = "b2";
-    sha256 = "sha256-vyqExulsV0wDijLotPO3RAOk9o4ne0Vq74KJKhSBrvo=";
+    sha256 = "sha256-qHnnUTSLY1yncqIjG+IMLoNauvgwU04qsvH7dZZ8AlI=";
   };
 
   postPatch = ''
@@ -32,6 +32,7 @@ python3Packages.buildPythonApplication rec {
 
   checkInputs = with python3Packages; [
     backoff
+    more-itertools
     pytestCheckHook
   ];
 
