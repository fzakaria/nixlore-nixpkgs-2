From: "Liam Garriga" <liam@garriga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] Update pkgs/applications/video/miru/default.nix
Date: Sun, 18 Jun 2023 14:27:19 +0000
Message-ID: <238429.patch.96946f4b458c@nixpkgs.nixlore.dev>
In-Reply-To: <238429@nixpkgs.nixlore.dev>
References: <238429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238429/commits/96946f4b458ce1e112897a637771c2eaa9cdeb8a
X-GitHub-Login: LyonSyonII
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Janik <80165193+Janik-Haag@users.noreply.github.com>
---
 pkgs/applications/video/miru/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/miru/default.nix b/pkgs/applications/video/miru/default.nix
index a3318f56c586..30e8acda7f61 100644
--- a/pkgs/applications/video/miru/default.nix
+++ b/pkgs/applications/video/miru/default.nix
@@ -32,9 +32,9 @@ appimageTools.wrapType2 rec {
     '';
 
   meta = with lib; {
-    inherit description;
-    inherit homepage;
-    inherit license;
+    description = "Bittorrent streaming software for cats. Stream anime torrents, real-time with no waiting for downloads (If xdg-open isn't working on login, try using ungoogled-chromium)";
+    homepage = "https://github.com/ThaUnknown/miru/";
+    license = lib.licenses.gpl3Only;
     platforms = [ "x86_64-linux" ];
     maintainers = with maintainers; [ lyonsyonii ];
   };
