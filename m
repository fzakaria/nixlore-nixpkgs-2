From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.std2: unstable-2023-07-05 -> unstable-2023-07-09
Date: Wed, 12 Jul 2023 21:19:55 +0000
Message-ID: <243151.patch.00ae83314299@nixpkgs.nixlore.dev>
In-Reply-To: <243151@nixpkgs.nixlore.dev>
References: <243151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243151/commits/00ae83314299592887b167d6c3a36ee8d63c6a1d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/std2/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/std2/default.nix b/pkgs/development/python-modules/std2/default.nix
index b4e21b974ccd..2b51f9caaec6 100644
--- a/pkgs/development/python-modules/std2/default.nix
+++ b/pkgs/development/python-modules/std2/default.nix
@@ -6,15 +6,15 @@
 
 buildPythonPackage {
   pname = "std2";
-  version = "unstable-2023-07-05";
+  version = "unstable-2023-07-09";
 
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "ms-jpq";
     repo = "std2";
-    rev = "1080b7b657f75352481808a906939d16b6d956a1";
-    hash = "sha256-shAuCZvyFGrW26uTnNeyvlAIABb1d9oeKpk9hQbtuEQ=";
+    rev = "2d5594b40585ecae60ce5175bee68cc8b3085ee6";
+    hash = "sha256-phGIWow7PGOtS1Pre1Gz0Xg6izGp6BiUTmze5jI/BwY=";
   };
 
   nativeBuildInputs = [ setuptools ];
