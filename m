From: "Liam Garriga" <liam@garriga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] Update pkgs/applications/video/miru/default.nix
Date: Sun, 18 Jun 2023 14:27:23 +0000
Message-ID: <238429.patch.39a2203987bb@nixpkgs.nixlore.dev>
In-Reply-To: <238429@nixpkgs.nixlore.dev>
References: <238429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238429/commits/39a2203987bb570a898ea570465ab1c94a3d51c3
X-GitHub-Login: LyonSyonII
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Janik <80165193+Janik-Haag@users.noreply.github.com>
---
 pkgs/applications/video/miru/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/miru/default.nix b/pkgs/applications/video/miru/default.nix
index e55ad89d5af7..8746688f6a80 100644
--- a/pkgs/applications/video/miru/default.nix
+++ b/pkgs/applications/video/miru/default.nix
@@ -24,7 +24,7 @@ appimageTools.wrapType2 rec {
 
   meta = with lib; {
     description = "Bittorrent streaming software for cats. Stream anime torrents, real-time with no waiting for downloads (If xdg-open isn't working on login, try using ungoogled-chromium)";
-    homepage = "https://github.com/ThaUnknown/miru/";
+    homepage = "https://github.com/ThaUnknown/miru";
     license = lib.licenses.gpl3Only;
     platforms = [ "x86_64-linux" ];
     maintainers = with maintainers; [ lyonsyonii ];
