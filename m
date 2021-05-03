From: "Diogo Xavier" <diogoxavierpinto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frugal: 3.14.2 -> 3.14.3
Date: Mon, 03 May 2021 11:13:28 +0000
Message-ID: <121586.patch.dbf1665daa9a@nixpkgs.nixlore.dev>
In-Reply-To: <121586@nixpkgs.nixlore.dev>
References: <121586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121586/commits/dbf1665daa9a0f4a07c368c23fc1b5891d943ed4
X-GitHub-Login: diogox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/frugal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/frugal/default.nix b/pkgs/development/tools/frugal/default.nix
index 1ce4139e75dc..e76b62d45cb3 100644
--- a/pkgs/development/tools/frugal/default.nix
+++ b/pkgs/development/tools/frugal/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "frugal";
-  version = "3.14.2";
+  version = "3.14.3";
 
   src = fetchFromGitHub {
     owner = "Workiva";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-Tcx0jYGKoyBj2vuTJI34TsyCBzXPyccZFqXA8jJNMQI=";
+    sha256 = "sha256-zns2XcydY4xxgF8FB6eje0pAt0DZnFOIAqXaSX0xoMg=";
   };
 
   subPackages = [ "." ];
