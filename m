From: "Goetz" <goetz-dev@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] JabRef: 5.7 -> 5.8
Date: Sun, 01 Jan 2023 22:51:27 +0000
Message-ID: <208679.patch.68d96eb98566@nixpkgs.nixlore.dev>
In-Reply-To: <208679@nixpkgs.nixlore.dev>
References: <208679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208679/commits/68d96eb98566a865a2ba0b2e0722a049527ada67
X-GitHub-Login: MrTarantoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update


Add missing hash
---
 pkgs/applications/office/jabref/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/office/jabref/default.nix b/pkgs/applications/office/jabref/default.nix
index a7b5a39d72f6..c90bb48c6864 100644
--- a/pkgs/applications/office/jabref/default.nix
+++ b/pkgs/applications/office/jabref/default.nix
@@ -13,14 +13,14 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "5.7";
+  version = "5.8";
   pname = "jabref";
 
   src = fetchFromGitHub {
     owner = "JabRef";
     repo = "jabref";
     rev = "v${version}";
-    hash = "sha256-wzBaAaxGsMPh64uW+bBOiycYfVCW9H5FCn06r6XdxeE=";
+    hash = "sha256-NOu0/+F3on9A9sybLCMlDb53FU2XVQ2ffiT+8ssvC2s=";
   };
 
   desktopItems = [
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
     forceShare = [ "dummy" ];
     outputHashMode = "recursive";
     outputHash = {
-      x86_64-linux = "sha256-OicHJVFxHGPE76bEDoLhkEhVcAJmplqjoh2I3nnVaLA=";
+      x86_64-linux = "sha256-X6gcVNsZUov1qDfS8PuOLQM7F/SovpjG+DwugLoJOvQ=";
       aarch64-linux = "sha256-8QWmweptL/+pSO6DhfBLaLcBrfKd4TDsDoXs4TgXvew=";
     }.${stdenv.hostPlatform.system} or (throw "Unsupported system ${stdenv.hostPlatform.system}");
   };
