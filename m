From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] goawk: 1.23.2 -> 1.23.3
Date: Sun, 11 Jun 2023 17:40:55 +0000
Message-ID: <237220.patch.e27487df8cba@nixpkgs.nixlore.dev>
In-Reply-To: <237220@nixpkgs.nixlore.dev>
References: <237220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237220/commits/e27487df8cba59e98247adb828b7bad8cd9adf7b
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/goawk/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/text/goawk/default.nix b/pkgs/tools/text/goawk/default.nix
index acbc2eb44dbd..f3da5980c2ae 100644
--- a/pkgs/tools/text/goawk/default.nix
+++ b/pkgs/tools/text/goawk/default.nix
@@ -1,14 +1,15 @@
 { buildGoModule, fetchFromGitHub, lib, stdenv, gawk }:
 
-buildGoModule rec {
+let version = "1.23.3";
+in buildGoModule {
   pname = "goawk";
-  version = "1.23.2";
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "benhoyt";
     repo = "goawk";
     rev = "v${version}";
-    sha256 = "sha256-mrByeZt/EkTbcqcp3eUquKkrz4tReEms1VEla511uQc=";
+    hash = "sha256-E7oxi0rwVCzA/pBJ9SS6t+zR+J+dF7SW+oP+vXXN2FQ=";
   };
 
   vendorHash = null;
