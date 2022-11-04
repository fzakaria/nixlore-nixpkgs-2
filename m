From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] victor-mono: Move LICENSE.txt to fonts directory
Date: Fri, 04 Nov 2022 08:46:29 +0000
Message-ID: <199485.patch.eb0b83a10495@nixpkgs.nixlore.dev>
In-Reply-To: <199485@nixpkgs.nixlore.dev>
References: <199485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199485/commits/eb0b83a10495948fa0226d7dd73f9079e6870611
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/victor-mono/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/data/fonts/victor-mono/default.nix b/pkgs/data/fonts/victor-mono/default.nix
index e351cea9fdb4..f2909658b4cd 100644
--- a/pkgs/data/fonts/victor-mono/default.nix
+++ b/pkgs/data/fonts/victor-mono/default.nix
@@ -21,6 +21,7 @@ fetchzip {
 
     mv $out/OTF $out/share/fonts/opentype
     mv $out/TTF $out/share/fonts/truetype
+    mv $out/LICENSE.txt $out/share/fonts/$name-LICENSE.txt
 
     rm -r $out/{EOT,WOFF,WOFF2}
   '';
