From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.robotframework-requests: 0.9.3 -> 0.9.4
Date: Sun, 30 Oct 2022 12:53:29 +0000
Message-ID: <198647.patch.f6ddbf25240c@nixpkgs.nixlore.dev>
In-Reply-To: <198647@nixpkgs.nixlore.dev>
References: <198647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198647/commits/f6ddbf25240c5b6f49229153b9060e87b7a66286
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/robotframework-requests/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/robotframework-requests/default.nix b/pkgs/development/python-modules/robotframework-requests/default.nix
index a81c24db7a78..5e33a1203038 100644
--- a/pkgs/development/python-modules/robotframework-requests/default.nix
+++ b/pkgs/development/python-modules/robotframework-requests/default.nix
@@ -8,12 +8,12 @@
 }:
 
 buildPythonPackage rec {
-  version = "0.9.3";
+  version = "0.9.4";
   pname = "robotframework-requests";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-C754uOezq5vsSWilG/N5XiZxABp4Cyt+vyriFSmI2jU=";
+    sha256 = "sha256-4AlDuFJsOL7Vw8ZhyBPsnVohBpYb2R2gBocSwqDUnoI=";
   };
 
   buildInputs = [ unittest2 ];
