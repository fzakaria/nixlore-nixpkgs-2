From: "Zaedus" <thezaedus@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] citra: use proper USE_SYSTEM_SDL2 cmake option
Date: Sun, 02 Apr 2023 08:26:11 +0000
Message-ID: <224337.patch.1ec4ffb9c370@nixpkgs.nixlore.dev>
In-Reply-To: <224337@nixpkgs.nixlore.dev>
References: <224337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224337/commits/1ec4ffb9c37064b2e4113da9fcf7dc3dc3f07891
X-GitHub-Login: Zaedus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/citra/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/emulators/citra/generic.nix b/pkgs/applications/emulators/citra/generic.nix
index 5a5c3c0ddab1..fc1a9340a492 100644
--- a/pkgs/applications/emulators/citra/generic.nix
+++ b/pkgs/applications/emulators/citra/generic.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     "-DUSE_SYSTEM_BOOST=ON"
     "-DCITRA_USE_BUNDLED_FFMPEG=OFF"
     "-DCITRA_USE_BUNDLED_QT=OFF"
-    "-DCITRA_USE_BUNDLED_SDL2=OFF"
+    "-DUSE_SYSTEM_SDL2=ON"
 
     # We dont want to bother upstream with potentially outdated compat reports
     "-DCITRA_ENABLE_COMPATIBILITY_REPORTING=ON"
