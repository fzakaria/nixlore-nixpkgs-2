From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pythonnet: 3.0.1 -> 3.0.2
Date: Tue, 05 Sep 2023 09:31:16 +0000
Message-ID: <253390.patch.11b710b1e9b4@nixpkgs.nixlore.dev>
In-Reply-To: <253390@nixpkgs.nixlore.dev>
References: <253390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253390/commits/11b710b1e9b4399d4272da54a34c28f7cf01d74b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pythonnet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pythonnet/default.nix b/pkgs/development/python-modules/pythonnet/default.nix
index 91dc505a3d834..3ec700149bedf 100644
--- a/pkgs/development/python-modules/pythonnet/default.nix
+++ b/pkgs/development/python-modules/pythonnet/default.nix
@@ -12,11 +12,11 @@
 
 let
   pname = "pythonnet";
-  version = "3.0.1";
+  version = "3.0.2";
   src = fetchPypi {
     pname = "pythonnet";
     inherit version;
-    sha256 = "sha256-7U9/f5VRVAQRLds9oWOOGhATy1bmTEjE+mAwPwKwo90=";
+    sha256 = "sha256-LN0cztxkp8m9cRvj0P0MSniTJHQTncVKppe+3edBx0Y=";
   };
 
   # This buildDotnetModule is used only to get nuget sources, the actual
