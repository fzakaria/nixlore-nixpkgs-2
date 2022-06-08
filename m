From: "Evan Stoll" <evanjsx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] polychromatic: remove `pkgconfig` from imports
Date: Wed, 08 Jun 2022 17:52:06 +0000
Message-ID: <176932.patch.eddc131a041a@nixpkgs.nixlore.dev>
In-Reply-To: <176932@nixpkgs.nixlore.dev>
References: <176932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176932/commits/eddc131a041ab776e7fb85d4fb330e9c2fa9d734
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/polychromatic/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/misc/polychromatic/default.nix b/pkgs/applications/misc/polychromatic/default.nix
index 842f49e89771..ac04a9ad357e 100644
--- a/pkgs/applications/misc/polychromatic/default.nix
+++ b/pkgs/applications/misc/polychromatic/default.nix
@@ -3,7 +3,6 @@
 , bash
 , cairo
 , glib
-, pkgconfig
 , qt5
 , hicolor-icon-theme
 , gdk-pixbuf
