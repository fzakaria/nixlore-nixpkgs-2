From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] kodi.packages: drop controllers.default and controllers.snes packages which are now included in a basic kodi install
Date: Tue, 16 Mar 2021 02:03:46 +0000
Message-ID: <116493.patch.028f24263200@nixpkgs.nixlore.dev>
In-Reply-To: <116493@nixpkgs.nixlore.dev>
References: <116493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116493/commits/028f2426320065a4e51004aa3d771df440217b4f
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/kodi/packages.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/video/kodi/packages.nix b/pkgs/applications/video/kodi/packages.nix
index 8e0ecbf9b9b7..db3f041418f7 100644
--- a/pkgs/applications/video/kodi/packages.nix
+++ b/pkgs/applications/video/kodi/packages.nix
@@ -186,15 +186,13 @@ let self = rec {
           inherit version src meta;
         };
       };
-    in (mkController "default")
-    // (mkController "dreamcast")
+    in (mkController "dreamcast")
     // (mkController "gba")
     // (mkController "genesis")
     // (mkController "mouse")
     // (mkController "n64")
     // (mkController "nes")
-    // (mkController "ps")
-    // (mkController "snes");
+    // (mkController "ps");
 
   hyper-launcher = let
     pname = "hyper-launcher";
