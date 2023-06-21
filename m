From: "sammypanda" <38725335+sammypanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] editorconfig fixes
Date: Wed, 21 Jun 2023 08:08:05 +0000
Message-ID: <238911.patch.425380cc9429@nixpkgs.nixlore.dev>
In-Reply-To: <238911@nixpkgs.nixlore.dev>
References: <238911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238911/commits/425380cc942979db8d8d5944b0cd2d2f1633a3d4
X-GitHub-Login: sammypanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rhythmbox/extensions/alternative-toolbar/default.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/rhythmbox/extensions/alternative-toolbar/default.nix b/pkgs/applications/audio/rhythmbox/extensions/alternative-toolbar/default.nix
index d526e8254b46..3d201f3da7a6 100644
--- a/pkgs/applications/audio/rhythmbox/extensions/alternative-toolbar/default.nix
+++ b/pkgs/applications/audio/rhythmbox/extensions/alternative-toolbar/default.nix
@@ -19,9 +19,9 @@ stdenv.mkDerivation rec {
         make install
     '';
 
-    # # package needs more work done to integrate with rhythmbox: 
+    # # package needs more work done to integrate with rhythmbox:
     # # - not sure how to join the $out of this package with the main rhythmbox one or link the relevant things to the home folder.
     #
     # installPhase = ''
     # '';
-}
\ No newline at end of file
+}
