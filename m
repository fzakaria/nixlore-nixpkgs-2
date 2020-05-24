From: "Jordi Masip" <jordi@masip.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/36] Use pkg-config instead of pkgconfig
Date: Sun, 24 May 2020 10:51:45 +0000
Message-ID: <88767.patch.1fb9989a654f@nixpkgs.nixlore.dev>
In-Reply-To: <88767@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767/commits/1fb9989a654f7ed2bc1a685a20e5b500b428753b
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/feedbackd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/feedbackd/default.nix b/pkgs/applications/misc/feedbackd/default.nix
index d9e2cf739630..575b50bcae99 100644
--- a/pkgs/applications/misc/feedbackd/default.nix
+++ b/pkgs/applications/misc/feedbackd/default.nix
@@ -2,7 +2,7 @@
 , fetchFromGitLab
 , meson
 , ninja
-, pkgconfig
+, pkg-config
 , cmake
 , wrapGAppsHook
 , glib
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
     cmake
     meson
     ninja
-    pkgconfig
+    pkg-config
     wrapGAppsHook
   ];
 
