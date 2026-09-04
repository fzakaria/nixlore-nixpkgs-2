From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jx: 3.17.80 -> 3.17.143
Date: Fri, 04 Sep 2026 20:45:59 +0000
Message-ID: <560003.patch.3f0037223782@nixpkgs.nixlore.dev>
In-Reply-To: <560003@nixpkgs.nixlore.dev>
References: <560003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560003/commits/3f0037223782a9604241f00ce04eb2051e9c0d03
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jx/jx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jx/jx/package.nix b/pkgs/by-name/jx/jx/package.nix
index ff0ec36687a1..345a444665c7 100644
--- a/pkgs/by-name/jx/jx/package.nix
+++ b/pkgs/by-name/jx/jx/package.nix
@@ -10,16 +10,16 @@
 # https://github.com/kubernetes/kube-openapi/pull/616
 buildGo126Module rec {
   pname = "jx";
-  version = "3.17.80";
+  version = "3.17.143";
 
   src = fetchFromGitHub {
     owner = "jenkins-x";
     repo = "jx";
     rev = "v${version}";
-    sha256 = "sha256-rRaJEqPk07obKfXvRAmluZYh+foj2FYMJxFbQPzOU2w=";
+    sha256 = "sha256-ufhNKTkJE7mmcfehJFkAwYaKCv8OIJPVFQvMC8C33Cs=";
   };
 
-  vendorHash = "sha256-Rupnzj1kw0den6O0RZ5Fg5pZWRsfLuor3ntAiQjfIn8=";
+  vendorHash = "sha256-Vxz9WpWt/WVNUYuxkz2I0cn9rGplGAIZKz2GmgDzd5I=";
 
   subPackages = [ "cmd" ];
 
