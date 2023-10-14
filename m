From: "Jan Kaifer" <jan@kaifer.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update balena etcher to 1.18.14 with electron 25
Date: Sat, 14 Oct 2023 12:47:34 +0000
Message-ID: <261053.patch.55d501f759b1@nixpkgs.nixlore.dev>
In-Reply-To: <261053@nixpkgs.nixlore.dev>
References: <261053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261053/commits/55d501f759b1ebd6401e58f10b071e41b47f0851
X-GitHub-Login: jankaifer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/etcher/default.nix | 2 +-
 pkgs/top-level/all-packages.nix    | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/etcher/default.nix b/pkgs/tools/misc/etcher/default.nix
index af9d5d6470d2..8699759e5d39 100644
--- a/pkgs/tools/misc/etcher/default.nix
+++ b/pkgs/tools/misc/etcher/default.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation rec {
   pname = "etcher";
-  version = "1.18.12";
+  version = "1.18.14";
 
   src = fetchurl {
     url = "https://github.com/balena-io/etcher/releases/download/v${version}/balena-etcher_${version}_amd64.deb";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ad3a3d781f2f..057a09b35510 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8000,7 +8000,7 @@ with pkgs;
   esshader = callPackage ../tools/graphics/esshader { };
 
   etcher = callPackage ../tools/misc/etcher {
-    electron = electron_19;
+    electron = electron_25;
   };
 
   ethercalc = callPackage ../servers/web-apps/ethercalc { };
