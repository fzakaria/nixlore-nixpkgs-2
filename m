From: "Pogobanane" <aenderboy@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cider: 1.5.6 -> 1.5.7
Date: Sun, 30 Oct 2022 21:31:41 +0000
Message-ID: <198718.patch.62b1738a741f@nixpkgs.nixlore.dev>
In-Reply-To: <198718@nixpkgs.nixlore.dev>
References: <198718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198718/commits/62b1738a741fbd2a8c68d33d04c10add7e4589c4
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c1e7bd7fa0e14fce7cf4847eb8fef2b21f73bff8)
---
 pkgs/applications/audio/cider/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/cider/default.nix b/pkgs/applications/audio/cider/default.nix
index 7a042f6ceb1e..7deb21bcef28 100644
--- a/pkgs/applications/audio/cider/default.nix
+++ b/pkgs/applications/audio/cider/default.nix
@@ -2,11 +2,11 @@
 
 appimageTools.wrapType2 rec {
   pname = "cider";
-  version = "1.5.6";
+  version = "1.5.7";
 
   src = fetchurl {
     url = "https://github.com/ciderapp/cider-releases/releases/download/v${version}/Cider-${version}.AppImage";
-    sha256 = "sha256-gn0dRoPPolujZ1ukuo/esSLwbhiPdcknIe9+W6iRaYw=";
+    sha256 = "sha256-fWpt7YxqEDa1U4CwyVZwgbiwe0lrh64v0cJG9pbNMUU=";
   };
 
   extraInstallCommands =
