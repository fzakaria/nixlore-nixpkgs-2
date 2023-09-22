From: =?utf-8?q?=E5=A5=94=E8=B7=91=E7=9A=84=E5=B0=8F=E8=8D=89?= <467195537@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] listen1: add maintainer
Date: Fri, 22 Sep 2023 08:14:21 +0000
Message-ID: <256639.patch.2b6a5a2cd203@nixpkgs.nixlore.dev>
In-Reply-To: <256639@nixpkgs.nixlore.dev>
References: <256639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256639/commits/2b6a5a2cd20369f5b74bb5328ee65f94354f7dda
X-GitHub-Login: running-grass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix             | 6 ++++++
 pkgs/applications/audio/listen1/default.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5c15b501cbad..8966bcab6d82 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14976,6 +14976,12 @@
     github = "rumpelsepp";
     githubId = 1961699;
   };
+  running-grass = {
+    name = "Leo Liu";
+    email = "467195537@qq.com";
+    github = "running-grass";
+    githubId = 17241154;
+  };
   rushmorem = {
     email = "rushmore@webenchanter.com";
     github = "rushmorem";
diff --git a/pkgs/applications/audio/listen1/default.nix b/pkgs/applications/audio/listen1/default.nix
index 7fa2ac666458..c8c1adef75fc 100644
--- a/pkgs/applications/audio/listen1/default.nix
+++ b/pkgs/applications/audio/listen1/default.nix
@@ -34,7 +34,7 @@ appimageTools.wrapType2 {
     description = "One for all free music in China";
     homepage = "http://listen1.github.io/listen1/";
     license = licenses.mit;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ running-grass ];
     platforms = [ "x86_64-linux" ];
   };
 }
