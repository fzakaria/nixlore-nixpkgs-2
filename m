From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wootility: 3.5.12 -> 3.6.16
Date: Sun, 29 Jan 2023 23:08:41 +0000
Message-ID: <213468.patch.4984d306fc28@nixpkgs.nixlore.dev>
In-Reply-To: <213468@nixpkgs.nixlore.dev>
References: <213468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213468/commits/4984d306fc28339d642aeaa86c84e4fc3eeaecec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/wootility/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/wootility/default.nix b/pkgs/tools/misc/wootility/default.nix
index 9ea514712331..55250464d288 100644
--- a/pkgs/tools/misc/wootility/default.nix
+++ b/pkgs/tools/misc/wootility/default.nix
@@ -7,14 +7,14 @@
 }:
 let
   pname = "wootility";
-  version = "3.5.12";
+  version = "3.6.16";
 in
 appimageTools.wrapType2 rec {
   name = "${pname}-${version}";
 
   src = fetchurl {
     url = "https://s3.eu-west-2.amazonaws.com/wooting-update/wootility-linux-latest/wootility-${version}.AppImage";
-    sha256 = "13bhckk25fzq9r9cdsg3yqjd4kn47asqdx8kw0in8iky4ri41vnc";
+    sha256 = "sha256-Zb32RK0pGxc08IgkZdV9qflPBX8Uy7T23O9YOB7RqFI=";
   };
 
   profile = ''
