From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] rPackages: fix builds requiring home
Date: Mon, 01 Nov 2021 19:21:09 +0000
Message-ID: <144149.patch.ed24de47abce@nixpkgs.nixlore.dev>
In-Reply-To: <144149@nixpkgs.nixlore.dev>
References: <144149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144149/commits/ed24de47abce645229cbafbcd8871096d2c7a490
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 5d1f2e5ab81c..c12e724115d5 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -774,6 +774,9 @@ let
     "shinyobjects"
     "wppi"
     "pins"
+    "CoTiMA"
+    "TBRDist"
+    "Rogue"
   ];
 
   packagesToSkipCheck = [
