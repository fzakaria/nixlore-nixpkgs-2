From: "Diogo Xavier" <diogoxavierpinto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frugal: 3.14.3 -> 3.14.4
Date: Wed, 05 May 2021 16:57:09 +0000
Message-ID: <121817.patch.de5b4506edca@nixpkgs.nixlore.dev>
In-Reply-To: <121817@nixpkgs.nixlore.dev>
References: <121817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121817/commits/de5b4506edcaed47f38b143f217203a9d3168a93
X-GitHub-Login: diogox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/frugal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/frugal/default.nix b/pkgs/development/tools/frugal/default.nix
index e76b62d45cb3..c8339fe6d851 100644
--- a/pkgs/development/tools/frugal/default.nix
+++ b/pkgs/development/tools/frugal/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "frugal";
-  version = "3.14.3";
+  version = "3.14.4";
 
   src = fetchFromGitHub {
     owner = "Workiva";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-zns2XcydY4xxgF8FB6eje0pAt0DZnFOIAqXaSX0xoMg=";
+    sha256 = "sha256-RFVn5aL5MqsB7heDPVUci3Eyq6F/qo3RmdEaZbsC+Ng=";
   };
 
   subPackages = [ "." ];
