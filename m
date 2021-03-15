From: "Pablo Ovelleiro Corral" <github@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] Update pkgs/development/python-modules/xstatic-font-awesome/default.nix
Date: Mon, 15 Mar 2021 15:12:29 +0000
Message-ID: <116429.patch.4cf943b531dc@nixpkgs.nixlore.dev>
In-Reply-To: <116429@nixpkgs.nixlore.dev>
References: <116429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116429/commits/4cf943b531dc1ed9abb68b59ceb0e99bd4b3e7e3
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../python-modules/xstatic-font-awesome/default.nix            | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/xstatic-font-awesome/default.nix b/pkgs/development/python-modules/xstatic-font-awesome/default.nix
index 786d2dc2757c..14f0cc8d342a 100644
--- a/pkgs/development/python-modules/xstatic-font-awesome/default.nix
+++ b/pkgs/development/python-modules/xstatic-font-awesome/default.nix
@@ -5,7 +5,8 @@ buildPythonPackage rec {
   version = "4.7.0.0";
 
   src = fetchPypi {
-    inherit pname version;
+    pname = "XStatic-Font-Awesome";
+    inherit version;
     sha256 = "e01fb480caaa7c7963dcb3328a4700e631bef6070db0e8b685816d220e685f6c";
   };
 
