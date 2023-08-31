From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.clr-loader: 0.2.5 -> 0.2.6
Date: Thu, 31 Aug 2023 16:34:03 +0000
Message-ID: <252596.patch.bad50db3c9d6@nixpkgs.nixlore.dev>
In-Reply-To: <252596@nixpkgs.nixlore.dev>
References: <252596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252596/commits/bad50db3c9d6d6a265049a95393964cd522950cc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/clr-loader/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/clr-loader/default.nix b/pkgs/development/python-modules/clr-loader/default.nix
index 213a57ff06210..c0122a0d3d9dc 100644
--- a/pkgs/development/python-modules/clr-loader/default.nix
+++ b/pkgs/development/python-modules/clr-loader/default.nix
@@ -12,11 +12,11 @@
 
 let
   pname = "clr-loader";
-  version = "0.2.5";
+  version = "0.2.6";
   src = fetchPypi {
     pname = "clr_loader";
     inherit version;
-    hash = "sha256-gu1ftlRynRT9iCludLtrhOss+5dv9LfUnU5En9eKIms=";
+    hash = "sha256-AZNIrmtqg8ekBtFFN8J3zs96OlOyY+w0LIHe1YRaZ+4=";
   };
 
   # This buildDotnetModule is used only to get nuget sources, the actual
