From: "Johannes Schleifenbaum" <johannes@js-webcoding.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] jellyfin-mpv-shim: 1.7.1 -> 1.8.1
Date: Wed, 10 Mar 2021 13:00:32 +0000
Message-ID: <115767.patch.9f511d351b2a@nixpkgs.nixlore.dev>
In-Reply-To: <115767@nixpkgs.nixlore.dev>
References: <115767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115767/commits/9f511d351b2a957a3cf12c8a34bef2842f3f42e9
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/jellyfin-mpv-shim/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/jellyfin-mpv-shim/default.nix b/pkgs/applications/video/jellyfin-mpv-shim/default.nix
index 121cd5d3017d..f8edc479abe3 100644
--- a/pkgs/applications/video/jellyfin-mpv-shim/default.nix
+++ b/pkgs/applications/video/jellyfin-mpv-shim/default.nix
@@ -8,6 +8,7 @@
 , jinja2
 , mpv
 , pillow
+, pydantic
 , pyqtwebengine
 , pystray
 , python-mpv-jsonipc
@@ -19,17 +20,18 @@
 
 buildPythonApplication rec {
   pname = "jellyfin-mpv-shim";
-  version = "1.7.1";
+  version = "1.8.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-Fo1auMiYUgJrJGJII+FfHspcke0r/VSSXzGwVNIHtEE=";
+    sha256 = "sha256-X7UL5uUegdtHc8PGucLc8OQpWnw0fxV88z4k5FgmIE0=";
   };
 
   propagatedBuildInputs = [
     jellyfin-apiclient-python
     mpv
     pillow
+    pydantic
     python-mpv-jsonipc
 
     # gui dependencies
