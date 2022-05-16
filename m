From: "Matt Huszagh" <huszaghmatt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] uhdm: use tag for version
Date: Mon, 16 May 2022 04:46:26 +0000
Message-ID: <173225.patch.30eca8eb6851@nixpkgs.nixlore.dev>
In-Reply-To: <173225@nixpkgs.nixlore.dev>
References: <173225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173225/commits/30eca8eb68519184b37fac1b447add1c7813ebdb
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/uhdm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/logic/uhdm/default.nix b/pkgs/applications/science/logic/uhdm/default.nix
index 6e5ad9c6bfeb..ada3858fdad5 100644
--- a/pkgs/applications/science/logic/uhdm/default.nix
+++ b/pkgs/applications/science/logic/uhdm/default.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "UHDM";
-  version = "2022.05.15";
+  version = "0.9.1.37";
 
   src = fetchFromGitHub {
     owner = "chipsalliance";
     repo = pname;
-    rev = "18ec4cce8c9414c135dc0e69155f777195dfe328";
-    hash = "sha256-ZWeMHHqgpdYlYzhRdTLXCe07dh0Pe8/ylU5TO3cAOmA=";
+    rev = "v${version}";
+    hash = "sha256-mhbgjdbnjZShfwgdZEZshiNkRMPLT5oGcAnrvfrO7DM=";
     fetchSubmodules = true;
   };
 
