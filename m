From: =?utf-8?q?=E5=A5=94=E8=B7=91=E7=9A=84=E5=B0=8F=E8=8D=89?= <467195537@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] anytype: add maintainer
Date: Fri, 22 Sep 2023 08:14:22 +0000
Message-ID: <256639.patch.478fad76dbae@nixpkgs.nixlore.dev>
In-Reply-To: <256639@nixpkgs.nixlore.dev>
References: <256639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256639/commits/478fad76dbae98cd36c5072127588116aab53959
X-GitHub-Login: running-grass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/anytype/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/anytype/default.nix b/pkgs/applications/misc/anytype/default.nix
index c7cfbe53d2de..76625c247110 100644
--- a/pkgs/applications/misc/anytype/default.nix
+++ b/pkgs/applications/misc/anytype/default.nix
@@ -34,7 +34,7 @@ appimageTools.wrapType2 {
     description = "P2P note-taking tool";
     homepage = "https://anytype.io/";
     license = licenses.unfree;
-    maintainers = with maintainers; [ bbigras ];
+    maintainers = with maintainers; [ bbigras running-grass];
     platforms = [ "x86_64-linux" ];
   };
 }
