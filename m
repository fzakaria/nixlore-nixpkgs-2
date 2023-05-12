From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python310Packages.icnsutil: 1.0.1 -> 1.1.0
Date: Fri, 12 May 2023 06:14:50 +0000
Message-ID: <231417.patch.abf376b749af@nixpkgs.nixlore.dev>
In-Reply-To: <231417@nixpkgs.nixlore.dev>
References: <231417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231417/commits/abf376b749af92c9e9b6924bc6913c01914f2e8e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/icnsutil/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/icnsutil/default.nix b/pkgs/development/python-modules/icnsutil/default.nix
index d01f1591f829..087aeafbd083 100644
--- a/pkgs/development/python-modules/icnsutil/default.nix
+++ b/pkgs/development/python-modules/icnsutil/default.nix
@@ -6,13 +6,13 @@
 
 buildPythonPackage rec {
   pname = "icnsutil";
-  version = "1.0.1";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "relikd";
     repo = pname;
-    rev = "v${version}";
-    hash = "sha256-TfQvAbP7iCpRQg2G+ejl245NCYo9DpYwMgiwY2BuJnY=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-tiq8h6s2noWLBIOIWcj8jfSqJFN01ee2uoHN4aFwn7s=";
   };
 
   doCheck = true;
