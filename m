From: "Antoine Roy-Gobeil" <antoine@plot.ly>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.dash-table: 4.7.0 -> 4.8.1
Date: Tue, 23 Jun 2020 21:27:16 +0000
Message-ID: <91378.patch.0a053a965fda@nixpkgs.nixlore.dev>
In-Reply-To: <91378@nixpkgs.nixlore.dev>
References: <91378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91378/commits/0a053a965fdaab558267783eca29b2ad20add85c
X-GitHub-Login: antoinerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dash-table/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dash-table/default.nix b/pkgs/development/python-modules/dash-table/default.nix
index 9c323c6fa33f..8cdf0408deee 100644
--- a/pkgs/development/python-modules/dash-table/default.nix
+++ b/pkgs/development/python-modules/dash-table/default.nix
@@ -5,11 +5,11 @@
 
 buildPythonPackage rec {
   pname = "dash_table";
-  version = "4.7.0";
+  version = "4.8.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0md7qqjpsarc8ymfccvsqgj6mgq8gxl09im5v5yxhv8hv24yy4jm";
+    sha256 = "16q0d9fidllxm7p51i5p4vzknnc09d114zqw3f4a2spr7llga7xj";
   };
 
   # No tests in archive
