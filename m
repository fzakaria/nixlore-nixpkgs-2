From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] innertube
Date: Sat, 31 Dec 2022 22:20:47 +0000
Message-ID: <208550.patch.20cd03cafa2f@nixpkgs.nixlore.dev>
In-Reply-To: <208550@nixpkgs.nixlore.dev>
References: <208550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208550/commits/20cd03cafa2fee3b640dd08533052120dfe3a3a2
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/innertube/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/innertube/default.nix b/pkgs/development/python-modules/innertube/default.nix
index e61f556e2951..b8ec51bb1577 100644
--- a/pkgs/development/python-modules/innertube/default.nix
+++ b/pkgs/development/python-modules/innertube/default.nix
@@ -3,6 +3,7 @@
 , buildPythonPackage
 , mediate
 , pytestCheckHook
+, httpx
 }:
 
 buildPythonPackage rec {
@@ -16,6 +17,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     mediate
+    httpx
   ];
 
   checkInputs = [
