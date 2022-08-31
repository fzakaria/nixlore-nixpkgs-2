From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/62] go_1_18: 1.18.2 -> 1.18.5
Date: Wed, 31 Aug 2022 10:15:54 +0000
Message-ID: <189097.patch.d945c63e8cf7@nixpkgs.nixlore.dev>
In-Reply-To: <189097@nixpkgs.nixlore.dev>
References: <189097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189097/commits/d945c63e8cf7c7f073002613aa7ff8759af119aa
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6e7fb72f0f91273f308285347128915025eb58c1)
(cherry picked from commit e4f3664e623e8d2a2e1adf0e28fbaf6f2e281999)
(cherry picked from commit eba5f13c08cd9fda50b4cf0e6499b7e39e729bc4)

Fixes CVE-2022-1705, CVE-2022-32148, CVE-2022-30631, CVE-2022-30633,
CVE-2022-28131, CVE-2022-30635, CVE-2022-30632, CVE-2022-30630, CVE-2022-1962
---
 pkgs/development/compilers/go/1.18.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.18.nix b/pkgs/development/compilers/go/1.18.nix
index 6f6e690e3545..d36cbc5e3c29 100644
--- a/pkgs/development/compilers/go/1.18.nix
+++ b/pkgs/development/compilers/go/1.18.nix
@@ -60,11 +60,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "go";
-  version = "1.18.2";
+  version = "1.18.5";
 
   src = fetchurl {
     url = "https://go.dev/dl/go${version}.src.tar.gz";
-    sha256 = "sha256-LETQPqLDQJITerkZumAvLCYaA40I60aFKKPzoo5WZ+I=";
+    sha256 = "sha256-mSDTMGoaxTbN0seW1ss8VLxVnCJvw8w5wy8eC9f1DSo=";
   };
 
   strictDeps = true;
