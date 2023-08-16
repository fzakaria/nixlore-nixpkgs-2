From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codux: 15.6.1 -> 15.8.0
Date: Wed, 16 Aug 2023 10:54:59 +0000
Message-ID: <249513.patch.00f671468444@nixpkgs.nixlore.dev>
In-Reply-To: <249513@nixpkgs.nixlore.dev>
References: <249513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249513/commits/00f6714684443dbc05e069f3d121e18a87b3df5a
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/codux/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/codux/default.nix b/pkgs/applications/editors/codux/default.nix
index ff068b259353..e8b4a2cd82a0 100644
--- a/pkgs/applications/editors/codux/default.nix
+++ b/pkgs/applications/editors/codux/default.nix
@@ -5,11 +5,11 @@
 
 let
   pname = "codux";
-  version = "15.6.1";
+  version = "15.8.0";
 
   src = fetchurl {
     url = "https://github.com/wixplosives/codux-versions/releases/download/${version}/Codux-${version}.x86_64.AppImage";
-    sha256 = "sha256-a8zv5pVtS80J2PTrUiW8AA3rJ+rPAAzaaT5DVBLK5JE=";
+    sha256 = "sha256-GU8VYdLQi+oSVQxsNhk1o8WoSQ+/kGE5oWBkLVwZOK8=";
   };
 
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
