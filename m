From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python37Packages.pytest_6: 6.0.1 -> 6.1.0
Date: Sat, 03 Oct 2020 09:37:22 +0000
Message-ID: <99453.patch.8d17ca1ba9e4@nixpkgs.nixlore.dev>
In-Reply-To: <99453@nixpkgs.nixlore.dev>
References: <99453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99453/commits/8d17ca1ba9e432c60fde889af5b20835b1d8a196
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest/default.nix b/pkgs/development/python-modules/pytest/default.nix
index ce742d65ba2d..d9de9ac33663 100644
--- a/pkgs/development/python-modules/pytest/default.nix
+++ b/pkgs/development/python-modules/pytest/default.nix
@@ -21,14 +21,14 @@
 }:
 
 buildPythonPackage rec {
-  version = "6.0.1";
+  version = "6.1.0";
   pname = "pytest";
 
   disabled = !isPy3k;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "85228d75db9f45e06e57ef9bf4429267f81ac7c0d742cc9ed63d09886a9fe6f4";
+    sha256 = "d010e24666435b39a4cf48740b039885642b6c273a3f77be3e7e03554d2806b7";
   };
 
   checkInputs = [ hypothesis pygments ];
