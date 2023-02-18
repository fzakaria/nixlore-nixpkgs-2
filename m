From: "PoweredByPie" <poweredbypie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] zls: 0.9.0 -> 0.10.0
Date: Sat, 18 Feb 2023 07:53:07 +0000
Message-ID: <216923.patch.3bf82c2f5b78@nixpkgs.nixlore.dev>
In-Reply-To: <216923@nixpkgs.nixlore.dev>
References: <216923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216923/commits/3bf82c2f5b78d408990fb527fe1607dfa44a1e85
X-GitHub-Login: poweredbypie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zigtools/zls/releases/tag/0.10.0
---
 pkgs/development/tools/language-servers/zls/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix                         | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/language-servers/zls/default.nix b/pkgs/development/tools/language-servers/zls/default.nix
index 8cb041b90b2e..fa3cecc18609 100644
--- a/pkgs/development/tools/language-servers/zls/default.nix
+++ b/pkgs/development/tools/language-servers/zls/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "zls";
-  version = "0.9.0";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "zigtools";
     repo = pname;
     rev = version;
-    sha256 = "sha256-MVo21qNCZop/HXBqrPcosGbRY+W69KNCc1DfnH47GsI=";
+    sha256 = "sha256-M0GG4KIMcHN+bEprUv6ISZkWNvWN12S9vqSKP+DRU9M=";
     fetchSubmodules = true;
   };
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4171ef847846..69d5a3522da7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17054,7 +17054,7 @@ with pkgs;
   verible = callPackage ../development/tools/language-servers/verible { };
 
   zls = callPackage ../development/tools/language-servers/zls {
-    zig = zig_0_9;
+    zig = zig_0_10;
   };
 
   ansible-later = with python3.pkgs; toPythonApplication ansible-later;
