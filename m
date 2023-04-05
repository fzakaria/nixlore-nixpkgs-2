From: "ckie" <git-525ff67@ckie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.ytmusicapi: 0.25.0 -> 0.25.2
Date: Wed, 05 Apr 2023 13:38:41 +0000
Message-ID: <224821.patch.6797148b3fdf@nixpkgs.nixlore.dev>
In-Reply-To: <224821@nixpkgs.nixlore.dev>
References: <224821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224821/commits/6797148b3fdf9bcff4447b6520e0587814ebd523
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was one of my first troubleshooting steps for the spotdl 4.1.3
bump, and it probably doesn't hurt to keep.
---
 pkgs/development/python-modules/ytmusicapi/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ytmusicapi/default.nix b/pkgs/development/python-modules/ytmusicapi/default.nix
index 5bc5ece21861..4f512690a7cb 100644
--- a/pkgs/development/python-modules/ytmusicapi/default.nix
+++ b/pkgs/development/python-modules/ytmusicapi/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "ytmusicapi";
-  version = "0.25.1";
+  version = "0.25.2";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-uc/fgDetSYaCRzff0SzfbRhs3TaKrfE2h6roWkkj8yQ=";
+    hash = "sha256-qjFlEA/1wOH0n5oEYxL4eMMe6oP94UrwcH4zaK6SP+Q=";
   };
 
   nativeBuildInputs = [
@@ -37,7 +37,6 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python API for YouTube Music";
     homepage = "https://github.com/sigma67/ytmusicapi";
-    changelog = "https://github.com/sigma67/ytmusicapi/releases/tag/${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ dotlambda ];
   };
