From: "Infinitive Witch" <infinitivewitch@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] komikku: 1.18.0 -> 1.19.0
Date: Sat, 22 Apr 2023 16:54:19 +0000
Message-ID: <227653.patch.a08168088124@nixpkgs.nixlore.dev>
In-Reply-To: <227653@nixpkgs.nixlore.dev>
References: <227653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227653/commits/a08168088124f93a03bbc10cac2b998c7f773ed3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Infinitive Witch <infinitivewitch@disroot.org>
---
 pkgs/applications/graphics/komikku/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/komikku/default.nix b/pkgs/applications/graphics/komikku/default.nix
index 47095322fb79..4f2a7bae4948 100644
--- a/pkgs/applications/graphics/komikku/default.nix
+++ b/pkgs/applications/graphics/komikku/default.nix
@@ -19,7 +19,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "komikku";
-  version = "1.18.0";
+  version = "1.19.0";
 
   format = "other";
 
@@ -27,7 +27,7 @@ python3.pkgs.buildPythonApplication rec {
     owner = "valos";
     repo = "Komikku";
     rev = "v${version}";
-    hash = "sha256-suqoYV+YsbCB7sUNzds6OoEMH9KO3bt2udok6oXXyls=";
+    hash = "sha256-4XhcmK9Dgk82ExzugY4SGRfWYC+IgCAxWS+cBURgT2o=";
   };
 
   nativeBuildInputs = [
