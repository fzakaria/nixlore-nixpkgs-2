From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! fixup! pantheon.wingpanel-indicator-sound: 6.0.1 -> 6.0.2
Date: Mon, 24 Oct 2022 18:35:50 +0000
Message-ID: <197601.patch.d6af3148fe8a@nixpkgs.nixlore.dev>
In-Reply-To: <197601@nixpkgs.nixlore.dev>
References: <197601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197601/commits/d6af3148fe8a23684f53a0047989b82774da3814
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pantheon/desktop/wingpanel-indicators/sound/default.nix     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/pantheon/desktop/wingpanel-indicators/sound/default.nix b/pkgs/desktops/pantheon/desktop/wingpanel-indicators/sound/default.nix
index ca7ae07584ec..758ecdf04bf6 100644
--- a/pkgs/desktops/pantheon/desktop/wingpanel-indicators/sound/default.nix
+++ b/pkgs/desktops/pantheon/desktop/wingpanel-indicators/sound/default.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    gnome-settings-daemon
+    gnome-settings-daemon # media-keys
     granite
     gtk3
     libcanberra-gtk3
