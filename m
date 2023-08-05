From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3.pkgs.clr-loader: normalize pname
Date: Sat, 05 Aug 2023 08:00:05 +0000
Message-ID: <247295.patch.809db2e8e5a7@nixpkgs.nixlore.dev>
In-Reply-To: <247295@nixpkgs.nixlore.dev>
References: <247295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247295/commits/809db2e8e5a7c240f1e19e0fc616b5f8b573a970
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/clr-loader/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/clr-loader/default.nix b/pkgs/development/python-modules/clr-loader/default.nix
index 2c74dc30d1c5..d642084a2bf0 100644
--- a/pkgs/development/python-modules/clr-loader/default.nix
+++ b/pkgs/development/python-modules/clr-loader/default.nix
@@ -9,10 +9,11 @@
 }:
 
 let
-  pname = "clr_loader";
+  pname = "clr-loader";
   version = "0.2.5";
   src = fetchPypi {
-    inherit pname version;
+    pname = "clr_loader";
+    inherit version;
     sha256 = "sha256-gu1ftlRynRT9iCludLtrhOss+5dv9LfUnU5En9eKIms=";
   };
 
