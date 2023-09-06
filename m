From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.epson-projector: 0.5.0 -> 0.5.1
Date: Wed, 06 Sep 2023 14:58:47 +0000
Message-ID: <253643.patch.2fe19d73d633@nixpkgs.nixlore.dev>
In-Reply-To: <253643@nixpkgs.nixlore.dev>
References: <253643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253643/commits/2fe19d73d633b5baa43835af31990c8a53f51863
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/epson-projector/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/epson-projector/default.nix b/pkgs/development/python-modules/epson-projector/default.nix
index 8054757dd0ab..66fb7964e53e 100644
--- a/pkgs/development/python-modules/epson-projector/default.nix
+++ b/pkgs/development/python-modules/epson-projector/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "epson-projector";
-  version = "0.5.0";
+  version = "0.5.1";
 
   src = fetchPypi {
     pname = "epson_projector";
     inherit version;
-    hash = "sha256-a9pRncC22DCKX+7ObC8PORpR+RGbOBor2lbwzfrU8tk=";
+    hash = "sha256-LwsdMuwvLifIP1PRNhfLi4TTZRp/cw9Bcf57vrsNrbI=";
   };
 
   propagatedBuildInputs = [
