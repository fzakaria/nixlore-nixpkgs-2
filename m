From: =?utf-8?q?Yannik_R=C3=B6del?= <hey@yannik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/admin/winbox/default.nix
Date: Sat, 16 Oct 2021 11:59:43 +0000
Message-ID: <141868.patch.0f050987999f@nixpkgs.nixlore.dev>
In-Reply-To: <141868@nixpkgs.nixlore.dev>
References: <141868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141868/commits/0f050987999fff224ba0c9d5618fb4ac1019234e
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/admin/winbox/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/winbox/default.nix b/pkgs/tools/admin/winbox/default.nix
index 0ff46df67f90..c8595ee10726 100644
--- a/pkgs/tools/admin/winbox/default.nix
+++ b/pkgs/tools/admin/winbox/default.nix
@@ -71,7 +71,7 @@ symlinkJoin {
   meta = with lib; {
     description = "Graphical configuration utility for RouterOS-based devices";
     homepage = "https://mikrotik.com";
-    downloadPage = "https:/ /mikrotik.com/download";
+    downloadPage = "https://mikrotik.com/download";
     changelog = "https://wiki.mikrotik.com/wiki/Winbox_changelog";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ yrd ];
