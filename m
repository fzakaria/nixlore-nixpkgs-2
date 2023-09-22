From: =?utf-8?q?=E5=A5=94=E8=B7=91=E7=9A=84=E5=B0=8F=E8=8D=89?= <467195537@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] listen1: remove maintainer
Date: Fri, 22 Sep 2023 08:14:20 +0000
Message-ID: <256639.patch.4dc42254d8c8@nixpkgs.nixlore.dev>
In-Reply-To: <256639@nixpkgs.nixlore.dev>
References: <256639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256639/commits/4dc42254d8c8019301893c0659b8bbe3a6bf91c7
X-GitHub-Login: running-grass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/listen1/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/listen1/default.nix b/pkgs/applications/audio/listen1/default.nix
index 03789743e959..7fa2ac666458 100644
--- a/pkgs/applications/audio/listen1/default.nix
+++ b/pkgs/applications/audio/listen1/default.nix
@@ -34,7 +34,7 @@ appimageTools.wrapType2 {
     description = "One for all free music in China";
     homepage = "http://listen1.github.io/listen1/";
     license = licenses.mit;
-    maintainers = with maintainers; [ bbigras ];
+    maintainers = with maintainers; [ ];
     platforms = [ "x86_64-linux" ];
   };
 }
