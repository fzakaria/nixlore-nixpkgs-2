From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.qtawesome: 1.1.1 -> 1.2.1
Date: Wed, 19 Oct 2022 23:27:54 +0000
Message-ID: <196839.patch.bad983d5a4f8@nixpkgs.nixlore.dev>
In-Reply-To: <196839@nixpkgs.nixlore.dev>
References: <196839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196839/commits/bad983d5a4f86bba367339da1e28a5909217f68d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qtawesome/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qtawesome/default.nix b/pkgs/development/python-modules/qtawesome/default.nix
index 4bb3303af467..e281c898d366 100644
--- a/pkgs/development/python-modules/qtawesome/default.nix
+++ b/pkgs/development/python-modules/qtawesome/default.nix
@@ -2,11 +2,11 @@
 
 buildPythonPackage rec {
   pname = "QtAwesome";
-  version = "1.1.1";
+  version = "1.2.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "ec02e200231fa68a146a93845890aa0432a7edcba14bf811ff6975cf9acdab5d";
+    sha256 = "sha256-9EDcqz1PyKz6WHXIxWXXvVjlN5Z6cDZ5SExcVnvj8SA=";
   };
 
   propagatedBuildInputs = [ qtpy six ];
