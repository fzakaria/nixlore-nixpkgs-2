From: "davidak" <git@davidak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timeline: 2.6.0 -> 2.9.0
Date: Mon, 11 Sep 2023 15:52:44 +0000
Message-ID: <254575.patch.7f8929c2c47e@nixpkgs.nixlore.dev>
In-Reply-To: <254575@nixpkgs.nixlore.dev>
References: <254575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254575/commits/7f8929c2c47e93a2ddc1637a2b6de7467c93faeb
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/timeline/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/timeline/default.nix b/pkgs/applications/office/timeline/default.nix
index 70776bb391bf..a917531bd7d7 100644
--- a/pkgs/applications/office/timeline/default.nix
+++ b/pkgs/applications/office/timeline/default.nix
@@ -9,12 +9,12 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "timeline";
-  version = "2.6.0";
+  version = "2.9.0";
   format = "other";
 
   src = fetchurl {
     url = "mirror://sourceforge/thetimelineproj/${pname}-${version}.zip";
-    sha256 = "sha256-qwH2mt3Va62QJKJGOpt5WV3QksqQaRGEif4CcPC5F2E=";
+    hash = "sha256-hXescSJbtsmbh6XEY6lf7LzP/51dYcVugXR5NbvXkWw=";
   };
 
   nativeBuildInputs = [ python3.pkgs.wrapPython copyDesktopItems wrapGAppsHook ];
