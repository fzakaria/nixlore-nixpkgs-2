From: "Thomas Desrosiers" <git@hive.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yubikey-manager: 4.0.1 -> 4.0.3
Date: Thu, 10 Jun 2021 03:37:36 +0000
Message-ID: <126438.patch.8c5bd90f9b8e@nixpkgs.nixlore.dev>
In-Reply-To: <126438@nixpkgs.nixlore.dev>
References: <126438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126438/commits/8c5bd90f9b8e366e3a6c5f43bc1cb62da19dfcf5
X-GitHub-Login: thomasdesr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/yubikey-manager/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/yubikey-manager/default.nix b/pkgs/tools/misc/yubikey-manager/default.nix
index 12b3aa0f05f6..ed4f76fa6270 100644
--- a/pkgs/tools/misc/yubikey-manager/default.nix
+++ b/pkgs/tools/misc/yubikey-manager/default.nix
@@ -3,11 +3,11 @@
 
 python3Packages.buildPythonPackage rec {
   pname = "yubikey-manager";
-  version = "4.0.1";
+  version = "4.0.3";
 
   srcs = fetchurl {
     url = "https://developers.yubico.com/${pname}/Releases/${pname}-${version}.tar.gz";
-    hash = "sha256-OxbKo5vwOBabU6/2hO4RMWiifo4IVIxz+DlcwP9xO/E=";
+    hash = "sha256-p7tv/bj6PMCnCU5j8Vhi60LxLiPmR1Cuf8xVdDVtZvQ=";
   };
 
   propagatedBuildInputs =
