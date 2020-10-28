From: "Dawid Sowa" <dawid_sowa@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gallery-dl: 1.15.1 -> 1.15.2
Date: Wed, 28 Oct 2020 22:11:00 +0000
Message-ID: <101977.patch.9c19dc07c9a9@nixpkgs.nixlore.dev>
In-Reply-To: <101977@nixpkgs.nixlore.dev>
References: <101977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101977/commits/9c19dc07c9a9a0a49c43ee87d5d8ba9b85e87d3f
X-GitHub-Login: dawidsowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gallery-dl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/gallery-dl/default.nix b/pkgs/applications/misc/gallery-dl/default.nix
index ffe7d4ec47de..0fa09d5d1da4 100644
--- a/pkgs/applications/misc/gallery-dl/default.nix
+++ b/pkgs/applications/misc/gallery-dl/default.nix
@@ -2,11 +2,11 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "gallery_dl";
-  version = "1.15.1";
+  version = "1.15.2";
 
   src = python3Packages.fetchPypi {
     inherit pname version;
-    sha256 = "1pysh0gz3f3dxk5bfkzaii4myrgik396mf6vlks50inpbnslmqsl";
+    sha256 = "0f2d1ixg0ir7ispxxggv378dc0m55k9y19075swf893maxf07f35";
   };
 
   propagatedBuildInputs = with python3Packages; [ requests ];
