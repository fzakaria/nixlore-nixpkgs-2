From: "rewine" <lhongxu@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dfilemanager: unstable-2020-09-04 -> unstable-2021-02-20
Date: Fri, 07 Apr 2023 15:33:58 +0000
Message-ID: <225169.patch.8ddb5204bc8c@nixpkgs.nixlore.dev>
In-Reply-To: <225169@nixpkgs.nixlore.dev>
References: <225169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225169/commits/8ddb5204bc8c3b2eedd5268e392ae2970e0f6498
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/file-managers/dfilemanager/default.nix | 6 +++---
 pkgs/top-level/all-packages.nix                          | 2 ++
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/file-managers/dfilemanager/default.nix b/pkgs/applications/file-managers/dfilemanager/default.nix
index 6a9453eb583a..2c374511af54 100644
--- a/pkgs/applications/file-managers/dfilemanager/default.nix
+++ b/pkgs/applications/file-managers/dfilemanager/default.nix
@@ -2,13 +2,13 @@
 
 mkDerivation {
   pname = "dfilemanager";
-  version = "unstable-2020-09-04";
+  version = "unstable-2021-02-20";
 
   src = fetchFromGitHub {
     owner = "probonopd";
     repo = "dfilemanager";
-    rev = "c592d643d76942dc2c2ccb6e4bfdf53f5e805e48";
-    sha256 = "7hIgaWjjOck5i4QbeVeQK7yrjK4yDoAZ5qY9RhM5ABY=";
+    rev = "61179500a92575e05cf9a71d401c388726bfd73d";
+    sha256 = "sha256-BHd2dZDVxy82vR6PyXIS5M6zBGJ4bQfOhdBCdOww4kc=";
   };
 
   nativeBuildInputs = [ cmake ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 781d5efafc71..da3259d90edd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29484,6 +29484,8 @@ with pkgs;
 
   dfasma = libsForQt5.callPackage ../applications/audio/dfasma { };
 
+  dfilemanager = libsForQt5.callPackage ../applications/file-managers/dfilemanager { };
+
   dht = callPackage ../applications/networking/p2p/dht { };
 
   dia = callPackage ../applications/graphics/dia { };
