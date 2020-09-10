From: "Kyle Wanzek" <kyle@bookbub.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] Fix sha
Date: Thu, 10 Sep 2020 14:14:06 +0000
Message-ID: <97663.patch.9b850a6ff4da@nixpkgs.nixlore.dev>
In-Reply-To: <97663@nixpkgs.nixlore.dev>
References: <97663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97663/commits/9b850a6ff4dafe3c0db132d24e45b4d9e06e5d6a
X-GitHub-Login: kyle-bookbub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/terraform/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
index 265500474a13..94fe1a3a3c80 100644
--- a/pkgs/applications/networking/cluster/terraform/default.nix
+++ b/pkgs/applications/networking/cluster/terraform/default.nix
@@ -132,7 +132,7 @@ in rec {
 
   terraform_0_13-beta2 = pluggable (generic {
     version = "0.13.0-beta2";
-    sha256 = "03ki7xgi70mziq3l15affdh4mxhz71bq2kyyv4qikmbd043ly9b5";
+    sha256 = "10ziiagx5w9l33ylh5gm036vs890cbylpkgjqsg0jg63gnxbzjki";
     passthru = { inherit plugins; };
   });
 
