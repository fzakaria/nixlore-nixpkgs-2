From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vorta: add changelog to meta
Date: Wed, 25 Jan 2023 07:05:15 +0000
Message-ID: <212547.patch.c9b7152cb21e@nixpkgs.nixlore.dev>
In-Reply-To: <212547@nixpkgs.nixlore.dev>
References: <212547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212547/commits/c9b7152cb21edc51d9bc1e4e6fdb29022be34245
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/backup/vorta/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/backup/vorta/default.nix b/pkgs/applications/backup/vorta/default.nix
index 394da8e82c59..05d3cc862635 100644
--- a/pkgs/applications/backup/vorta/default.nix
+++ b/pkgs/applications/backup/vorta/default.nix
@@ -14,7 +14,7 @@ python3Packages.buildPythonApplication rec {
     owner = "borgbase";
     repo = "vorta";
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-okxZ1kALB5l94ShStAJLfzD37MLhob8MCzhbqfVISkw=";
+    hash = "sha256-okxZ1kALB5l94ShStAJLfzD37MLhob8MCzhbqfVISkw=";
   };
 
   nativeBuildInputs = [ wrapQtAppsHook ];
@@ -84,10 +84,11 @@ python3Packages.buildPythonApplication rec {
   ];
 
   meta = with lib; {
-    license = licenses.gpl3Only;
+    changelog = "https://github.com/borgbase/vorta/releases/tag/v0.8.10";
+    description = "Desktop Backup Client for Borg";
     homepage = "https://vorta.borgbase.com/";
+    license = licenses.gpl3Only;
     maintainers = with maintainers; [ ma27 ];
-    description = "Desktop Backup Client for Borg";
     platforms = platforms.linux;
   };
 }
