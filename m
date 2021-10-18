From: "rembo10" <rembo10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fix whitespace
Date: Mon, 18 Oct 2021 15:54:12 +0000
Message-ID: <142098.patch.e6453af81d15@nixpkgs.nixlore.dev>
In-Reply-To: <142098@nixpkgs.nixlore.dev>
References: <142098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142098/commits/e6453af81d1516974ef799ca3de2aa4a21843732
X-GitHub-Login: rembo10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/barman/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/barman/default.nix b/pkgs/tools/misc/barman/default.nix
index a49d2606f2d6..c1f6c2ebc9ee 100644
--- a/pkgs/tools/misc/barman/default.nix
+++ b/pkgs/tools/misc/barman/default.nix
@@ -2,7 +2,7 @@
 , lib
 , python39Packages
 }:
-let 
+let
   pythonPackages = python39Packages;
 in
 pythonPackages.buildPythonApplication rec {
@@ -16,9 +16,9 @@ pythonPackages.buildPythonApplication rec {
     sha256 = "127cqndg0405rad9jzba1mfhpqmyfa3kx16w345kd4n822w17ak9";
   };
 
-  checkInputs = with pythonPackages; [ 
+  checkInputs = with pythonPackages; [
     mock
-    pytestCheckHook 
+    pytestCheckHook
   ];
 
   propagatedBuildInputs = with pythonPackages; [
