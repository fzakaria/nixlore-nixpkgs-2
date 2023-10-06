From: "Nico Pulido-Mateo" <13149442+npulidomateo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] typora: remove maintainer jensbin
Date: Fri, 06 Oct 2023 20:14:17 +0000
Message-ID: <259450.patch.9b4f78b7bad2@nixpkgs.nixlore.dev>
In-Reply-To: <259450@nixpkgs.nixlore.dev>
References: <259450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259450/commits/9b4f78b7bad2af6337c13ff8b84119cfa39dad06
X-GitHub-Login: npulidomateo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/typora/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/typora/default.nix b/pkgs/applications/editors/typora/default.nix
index d76dbbffdcb7..5332e0b5d05b 100644
--- a/pkgs/applications/editors/typora/default.nix
+++ b/pkgs/applications/editors/typora/default.nix
@@ -98,7 +98,7 @@ in stdenv.mkDerivation {
     description = "A markdown editor, a markdown reader";
     homepage = "https://typora.io/";
     license = licenses.unfree;
-    maintainers = with maintainers; [ jensbin npulidomateo ];
+    maintainers = with maintainers; [ npulidomateo ];
     platforms = [ "x86_64-linux" ];
   };
 }
