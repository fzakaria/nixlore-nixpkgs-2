From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] rPackages.{HierO,tiledb,x13binary,switchr}: mark broken
Date: Sat, 06 Nov 2021 00:24:44 +0000
Message-ID: <144820.patch.30e8835d5c42@nixpkgs.nixlore.dev>
In-Reply-To: <144820@nixpkgs.nixlore.dev>
References: <144820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144820/commits/30e8835d5c42cb19e32c8fec0ee4113a4fb6426e
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 1413d1f93363..c697384707ed 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -851,9 +851,13 @@ let
     "NetLogoR"
     "x13binary"
     "valse"
+    "HierO"
 
     # Impure network access during build
     "waddR"
+    "tiledb"
+    "x13binary"
+    "switchr"
 
     # ExperimentHub dependents, require net access during build
     "DuoClustering2018"
