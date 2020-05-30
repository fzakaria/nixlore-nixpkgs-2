From: "Moritz Schaefer" <mail@moritzs.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] sort new packages alphabetically
Date: Sat, 30 May 2020 12:22:36 +0000
Message-ID: <89213.patch.e35bf006009c@nixpkgs.nixlore.dev>
In-Reply-To: <89213@nixpkgs.nixlore.dev>
References: <89213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89213/commits/e35bf006009c4b30ad713a458c3dc0c5a312f432
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7605908dab99..b9bbc8f11129 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7407,25 +7407,25 @@ in {
 
   rxv     = callPackage ../development/python-modules/rxv     { };
 
-  typechecks = callPackage ../development/python-modules/typechecks { };
-
   datacache = callPackage ../development/python-modules/datacache { };
 
-  memoized-property = callPackage ../development/python-modules/memoized-property { };
+  gffutils = callPackage ../development/python-modules/gffutils { };
 
   gtfparse = callPackage ../development/python-modules/gtfparse { };
 
-  serializable = callPackage ../development/python-modules/serializable { };
+  memoized-property = callPackage ../development/python-modules/memoized-property { };
 
-  tinytimer = callPackage ../development/python-modules/tinytimer { };
+  pybedtools = callPackage ../development/python-modules/pybedtools { };
 
   pyensembl = callPackage ../development/python-modules/pyensembl { };
 
-  gffutils = callPackage ../development/python-modules/gffutils { };
-
   scikit-plot = callPackage ../development/python-modules/scikit-plot { };
 
-  pybedtools = callPackage ../development/python-modules/pybedtools { };
+  serializable = callPackage ../development/python-modules/serializable { };
+
+  tinytimer = callPackage ../development/python-modules/tinytimer { };
+
+  typechecks = callPackage ../development/python-modules/typechecks { };
 });
 
 in fix' (extends overrides packages)
