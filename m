From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxp: 1.7.2 -> 1.9.2
Date: Mon, 28 Jun 2021 16:45:10 +0000
Message-ID: <128525.patch.26f2f62be0c7@nixpkgs.nixlore.dev>
In-Reply-To: <128525@nixpkgs.nixlore.dev>
References: <128525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128525/commits/26f2f62be0c7a8b1e48bb14ea89c0f3f9c38da6a
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tmuxp/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/tmuxp/default.nix b/pkgs/tools/misc/tmuxp/default.nix
index 9e97f0d892bf..eab9614fc78f 100644
--- a/pkgs/tools/misc/tmuxp/default.nix
+++ b/pkgs/tools/misc/tmuxp/default.nix
@@ -1,14 +1,14 @@
-{ lib, python }:
+{ lib, python3 }:
 
-with python.pkgs;
+with python3.pkgs;
 
 buildPythonApplication rec {
   pname = "tmuxp";
-  version = "1.7.2";
+  version = "1.9.2";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "14296b62db260420d4600dcd805408ea908b3a78d4ea0a6a403d092fdbf6d075";
+    sha256 = "0hy21qa80namd2s6zqhf1wkn7f7dpp59sbr32726nl5vi9n566fx";
   };
 
   postPatch = ''
