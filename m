From: "j.r" <j.r@jugendhacker.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fdroidserver: 2.1 -> 2.1.1
Date: Mon, 07 Nov 2022 15:55:12 +0000
Message-ID: <200039.patch.996fa2bca21a@nixpkgs.nixlore.dev>
In-Reply-To: <200039@nixpkgs.nixlore.dev>
References: <200039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200039/commits/996fa2bca21a1bde349cf02f76a807a564c8e565
X-GitHub-Login: jugendhacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/fdroidserver/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/fdroidserver/default.nix b/pkgs/development/tools/fdroidserver/default.nix
index e0f9a7269450..69c4e9907804 100644
--- a/pkgs/development/tools/fdroidserver/default.nix
+++ b/pkgs/development/tools/fdroidserver/default.nix
@@ -5,14 +5,14 @@
 }:
 
 python.pkgs.buildPythonApplication rec {
-  version = "2.1";
+  version = "2.1.1";
   pname = "fdroidserver";
 
   src = fetchFromGitLab {
     owner = "fdroid";
     repo = "fdroidserver";
     rev = version;
-    sha256 = "0xmmjj7f05p4q8xbbkxqns2vvk2rsvb9n43vjdv0wbydmgpa34k7";
+    sha256 = "0qg4vxjcgm05dqk3kyj8lry9wh5bxy0qwz70fiyxb5bi1kwai9ss";
   };
 
   postPatch = ''
