From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pypdf2: 1.26.0 -> 1.27.0
Date: Thu, 07 Apr 2022 21:05:43 +0000
Message-ID: <167771.patch.a64c6a0a9ddf@nixpkgs.nixlore.dev>
In-Reply-To: <167771@nixpkgs.nixlore.dev>
References: <167771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167771/commits/a64c6a0a9ddf04b29c7b046468df63c2bb9b4ce6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pypdf2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypdf2/default.nix b/pkgs/development/python-modules/pypdf2/default.nix
index 26d27f4455af..7dd8510fd4e5 100644
--- a/pkgs/development/python-modules/pypdf2/default.nix
+++ b/pkgs/development/python-modules/pypdf2/default.nix
@@ -8,11 +8,11 @@
 
 buildPythonPackage rec {
   pname = "PyPDF2";
-  version = "1.26.0";
+  version = "1.27.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "11a3aqljg4sawjijkvzhs3irpw0y67zivqpbjpm065ha5wpr13z2";
+    sha256 = "sha256-IPtnlXEunR6nOuYaPjxMlYDAUaMaa5lh37VURcbOXWo=";
   };
 
   LC_ALL = "en_US.UTF-8";
