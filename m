From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] qtcurve: move to libsForQt5 its a theme engine like qtstyleplugin-kvantum
Date: Wed, 04 Nov 2020 07:44:32 +0000
Message-ID: <102727.patch.d1946fd66f16@nixpkgs.nixlore.dev>
In-Reply-To: <102727@nixpkgs.nixlore.dev>
References: <102727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102727/commits/d1946fd66f162921188a71eabca341437b35149a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 32fcaed630b4..a8e4c9f50aac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15335,6 +15335,8 @@ in
       withQt5 = true;
     };
 
+    qtcurve = callPackage ../data/themes/qtcurve {};
+
     qtutilities = callPackage ../development/libraries/qtutilities { };
 
     qtinstaller = callPackage ../development/libraries/qtinstaller { };
@@ -19526,8 +19528,6 @@ in
 
   qogir-theme = callPackage ../data/themes/qogir { };
 
-  qtcurve = libsForQt514.callPackage ../data/themes/qtcurve {};
-
   redhat-official-fonts = callPackage ../data/fonts/redhat-official { };
 
   route159 = callPackage ../data/fonts/route159 { };
