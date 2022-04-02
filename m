From: "illustris" <rharikrishnan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spark: 3.1.2 -> 3.1.3
Date: Sat, 02 Apr 2022 17:31:45 +0000
Message-ID: <166949.patch.a907688e23f7@nixpkgs.nixlore.dev>
In-Reply-To: <166949@nixpkgs.nixlore.dev>
References: <166949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166949/commits/a907688e23f7db141d96f6c84a044e69c85b0d89
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

backport ff86a2f24f26bf8846a90e43f273d56e75103ab8

Fixes: CVE-2021-38296
---
 pkgs/applications/networking/cluster/spark/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/spark/default.nix b/pkgs/applications/networking/cluster/spark/default.nix
index 8af7ea3d7823..f7263be52afd 100644
--- a/pkgs/applications/networking/cluster/spark/default.nix
+++ b/pkgs/applications/networking/cluster/spark/default.nix
@@ -56,11 +56,11 @@ let
 in {
   spark3 = spark rec {
     pname = "spark";
-    version = "3.1.2";
+    version = "3.1.3";
 
     src = fetchzip {
       url    = "mirror://apache/spark/${pname}-${version}/${pname}-${version}-bin-without-hadoop.tgz";
-      sha256 = "1bgh2y6jm7wqy6yc40rx68xkki31i3jiri2yixb1bm0i9pvsj9yf";
+      sha256 = "sha256-RIQyN5YjxFLfNIrETR3Vv99zsHxt77rhOXHIThCI2Y8=";
     };
   };
   spark2 = spark rec {
