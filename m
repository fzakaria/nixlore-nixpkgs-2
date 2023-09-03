From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skaffold: 2.6.3 -> 2.7.0
Date: Sun, 03 Sep 2023 01:10:41 +0000
Message-ID: <253016.patch.6845d327bffe@nixpkgs.nixlore.dev>
In-Reply-To: <253016@nixpkgs.nixlore.dev>
References: <253016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253016/commits/6845d327bffea239d039d550280b13757e54ce5b
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/skaffold/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/skaffold/default.nix b/pkgs/development/tools/skaffold/default.nix
index 78bfd893062bf..0b9020416d3bf 100644
--- a/pkgs/development/tools/skaffold/default.nix
+++ b/pkgs/development/tools/skaffold/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "skaffold";
-  version = "2.6.3";
+  version = "2.7.0";
 
   src = fetchFromGitHub {
     owner = "GoogleContainerTools";
     repo = "skaffold";
     rev = "v${version}";
-    hash = "sha256-Jguy1h1Gb94cHGfXpiUF6A9MsRPA8lg99ej5uDtRp1s=";
+    hash = "sha256-uKrHWFyHuGX5dzrEvl7x305QgFOraS0L6J7gAFloUYc=";
   };
 
   vendorHash = null;
