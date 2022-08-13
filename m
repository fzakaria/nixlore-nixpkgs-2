From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipenv: 2022.7.24 -> 2022.8.14
Date: Sat, 13 Aug 2022 19:38:01 +0000
Message-ID: <186485.patch.203593e72ee8@nixpkgs.nixlore.dev>
In-Reply-To: <186485@nixpkgs.nixlore.dev>
References: <186485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186485/commits/203593e72ee8fa209b1a52a75764275e2801b944
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pipenv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/pipenv/default.nix b/pkgs/development/tools/pipenv/default.nix
index 77089d133afa..ba2264098539 100644
--- a/pkgs/development/tools/pipenv/default.nix
+++ b/pkgs/development/tools/pipenv/default.nix
@@ -19,11 +19,11 @@ let
 
 in buildPythonApplication rec {
   pname = "pipenv";
-  version = "2022.7.24";
+  version = "2022.8.14";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-N05jRQIg16uymMuu4GxLAidObxyyznt7Z3/V/T3TCEE=";
+    sha256 = "sha256-Ig8YY+49Z/4HPX0U3606DNna/hvOTHlw2mrRZGfRLwY=";
   };
 
   LC_ALL = "en_US.UTF-8";
