From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/64] treewide: fix misspellings of "configuration"
Date: Thu, 12 May 2022 06:17:49 +0000
Message-ID: <172663.patch.c12a42aded6e@nixpkgs.nixlore.dev>
In-Reply-To: <172663@nixpkgs.nixlore.dev>
References: <172663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172663/commits/c12a42aded6e9a719fb7ce947649ee5747c9ed61
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/corefonts/no-op.conf       | 2 +-
 pkgs/data/fonts/vista-fonts-chs/no-op.conf | 2 +-
 pkgs/data/fonts/vista-fonts-cht/no-op.conf | 2 +-
 pkgs/data/fonts/vista-fonts/no-op.conf     | 2 +-
 pkgs/tools/security/doppler/default.nix    | 2 +-
 5 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/data/fonts/corefonts/no-op.conf b/pkgs/data/fonts/corefonts/no-op.conf
index 3f8a9b9b5444..83fca33b4b79 100644
--- a/pkgs/data/fonts/corefonts/no-op.conf
+++ b/pkgs/data/fonts/corefonts/no-op.conf
@@ -1,7 +1,7 @@
 <?xml version="1.0" encoding="UTF-8"?>
 <!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
 <fontconfig>
-  <!-- This configuation is intentionally left empty in order to
+  <!-- This configuration is intentionally left empty in order to
        override any other font package that may wish to set up an
        alias for the Microsoft @fontname@ font. If you actually do
        want to have the alias then please change the priority of that
diff --git a/pkgs/data/fonts/vista-fonts-chs/no-op.conf b/pkgs/data/fonts/vista-fonts-chs/no-op.conf
index 20d1b49d1580..b6eb252efe0d 100644
--- a/pkgs/data/fonts/vista-fonts-chs/no-op.conf
+++ b/pkgs/data/fonts/vista-fonts-chs/no-op.conf
@@ -1,7 +1,7 @@
 <?xml version="1.0" encoding="UTF-8"?>
 <!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
 <fontconfig>
-  <!-- This configuation is intentionally left empty in order to
+  <!-- This configuration is intentionally left empty in order to
        override any other font package that may wish to set up an
        alias for the @fontname@ font. If you actually do
        want to have the alias then please change the priority of that
diff --git a/pkgs/data/fonts/vista-fonts-cht/no-op.conf b/pkgs/data/fonts/vista-fonts-cht/no-op.conf
index 3f8a9b9b5444..83fca33b4b79 100644
--- a/pkgs/data/fonts/vista-fonts-cht/no-op.conf
+++ b/pkgs/data/fonts/vista-fonts-cht/no-op.conf
@@ -1,7 +1,7 @@
 <?xml version="1.0" encoding="UTF-8"?>
 <!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
 <fontconfig>
-  <!-- This configuation is intentionally left empty in order to
+  <!-- This configuration is intentionally left empty in order to
        override any other font package that may wish to set up an
        alias for the Microsoft @fontname@ font. If you actually do
        want to have the alias then please change the priority of that
diff --git a/pkgs/data/fonts/vista-fonts/no-op.conf b/pkgs/data/fonts/vista-fonts/no-op.conf
index 3f8a9b9b5444..83fca33b4b79 100644
--- a/pkgs/data/fonts/vista-fonts/no-op.conf
+++ b/pkgs/data/fonts/vista-fonts/no-op.conf
@@ -1,7 +1,7 @@
 <?xml version="1.0" encoding="UTF-8"?>
 <!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
 <fontconfig>
-  <!-- This configuation is intentionally left empty in order to
+  <!-- This configuration is intentionally left empty in order to
        override any other font package that may wish to set up an
        alias for the Microsoft @fontname@ font. If you actually do
        want to have the alias then please change the priority of that
diff --git a/pkgs/tools/security/doppler/default.nix b/pkgs/tools/security/doppler/default.nix
index 8b21ef160a2f..7419b10f1aeb 100644
--- a/pkgs/tools/security/doppler/default.nix
+++ b/pkgs/tools/security/doppler/default.nix
@@ -21,7 +21,7 @@ buildGoModule rec {
 
   meta = with lib; {
     homepage = "https://doppler.com";
-    description = "The official CLI for interacting with your Doppler Enclave secrets and configuation";
+    description = "The official CLI for interacting with your Doppler Enclave secrets and configuration";
     license = licenses.asl20;
     maintainers = with maintainers; [ lucperkins ];
   };
