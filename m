From: "Hedtke, Moritz" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] Make them default values
Date: Mon, 12 Apr 2021 20:34:52 +0000
Message-ID: <119262.patch.33c064934439@nixpkgs.nixlore.dev>
In-Reply-To: <119262@nixpkgs.nixlore.dev>
References: <119262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119262/commits/33c0649344391b6400a8ea4ceab974d79386e667
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/peertube.nix | 26 ++++++++++----------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
index 63708a9e00a5..7971d3d54a92 100644
--- a/nixos/modules/services/web-apps/peertube.nix
+++ b/nixos/modules/services/web-apps/peertube.nix
@@ -219,19 +219,19 @@ in {
 
     services.peertube.settings = {
       storage = {
-        tmp = "/var/lib/peertube/storage/tmp/";
-        avatars = "/var/lib/peertube/storage/avatars/";
-        videos = "/var/lib/peertube/storage/videos/";
-        streaming_playlists = "/var/lib/peertube/storage/streaming-playlists/";
-        redundancy = "/var/lib/peertube/storage/redundancy/";
-        logs = "/var/lib/peertube/storage/logs/";
-        previews = "/var/lib/peertube/storage/previews/";
-        thumbnails = "/var/lib/peertube/storage/thumbnails/";
-        torrents = "/var/lib/peertube/storage/torrents/";
-        captions = "/var/lib/peertube/storage/captions/";
-        cache = "/var/lib/peertube/storage/cache/";
-        plugins = "/var/lib/peertube/storage/plugins/";
-        client_overrides = "/var/lib/peertube/storage/client-overrides/";
+        tmp = lib.mkDefault "/var/lib/peertube/storage/tmp/";
+        avatars = lib.mkDefault "/var/lib/peertube/storage/avatars/";
+        videos = lib.mkDefault "/var/lib/peertube/storage/videos/";
+        streaming_playlists = lib.mkDefault "/var/lib/peertube/storage/streaming-playlists/";
+        redundancy = lib.mkDefault "/var/lib/peertube/storage/redundancy/";
+        logs = lib.mkDefault "/var/lib/peertube/storage/logs/";
+        previews = lib.mkDefault "/var/lib/peertube/storage/previews/";
+        thumbnails = lib.mkDefault "/var/lib/peertube/storage/thumbnails/";
+        torrents = lib.mkDefault "/var/lib/peertube/storage/torrents/";
+        captions = lib.mkDefault "/var/lib/peertube/storage/captions/";
+        cache = lib.mkDefault "/var/lib/peertube/storage/cache/";
+        plugins = lib.mkDefault "/var/lib/peertube/storage/plugins/";
+        client_overrides = lib.mkDefault "/var/lib/peertube/storage/client-overrides/";
       };
     };
 
