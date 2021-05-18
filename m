From: "Michael Francis" <edude03@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] undo mwo changes
Date: Tue, 18 May 2021 01:35:53 +0000
Message-ID: <123430.patch.0455f5bc1a7c@nixpkgs.nixlore.dev>
In-Reply-To: <123430@nixpkgs.nixlore.dev>
References: <123430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123430/commits/0455f5bc1a7c5942437c8b6521ca414e28694eed
X-GitHub-Login: edude03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mwoauth/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mwoauth/default.nix b/pkgs/development/python-modules/mwoauth/default.nix
index cd2f851f0ce9..8743329917e7 100644
--- a/pkgs/development/python-modules/mwoauth/default.nix
+++ b/pkgs/development/python-modules/mwoauth/default.nix
@@ -1,7 +1,7 @@
 { lib
 , buildPythonPackage
 , six
-, pyjwt1
+, pyjwt
 , requests
 , oauthlib
 , requests_oauthlib
@@ -19,7 +19,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     oauthlib
-    pyjwt1
+    pyjwt
     requests
     requests_oauthlib
     six
