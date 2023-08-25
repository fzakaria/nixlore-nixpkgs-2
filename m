From: "Ludovico Piero" <ludovicopiero@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wl-screenrec: add meta.mainProgram
Date: Fri, 25 Aug 2023 10:08:42 +0000
Message-ID: <251340.patch.c23080ca364e@nixpkgs.nixlore.dev>
In-Reply-To: <251340@nixpkgs.nixlore.dev>
References: <251340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251340/commits/c23080ca364e55970987c75883491c1744db0615
X-GitHub-Login: LudovicoPiero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/wayland/wl-screenrec/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/wayland/wl-screenrec/default.nix b/pkgs/tools/wayland/wl-screenrec/default.nix
index 8f09b806f6af8..c7f42cba64300 100644
--- a/pkgs/tools/wayland/wl-screenrec/default.nix
+++ b/pkgs/tools/wayland/wl-screenrec/default.nix
@@ -34,6 +34,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/russelltg/wl-screenrec";
     license = licenses.asl20;
     platforms = platforms.linux;
+    mainProgram = "wl-screenrec";
     maintainers = with maintainers; [ colemickens ];
   };
 }
