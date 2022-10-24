From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fixup! pantheon.wingpanel-indicator-sound: 6.0.1 -> 6.0.2
Date: Mon, 24 Oct 2022 18:35:49 +0000
Message-ID: <197601.patch.ab2fad060ea9@nixpkgs.nixlore.dev>
In-Reply-To: <197601@nixpkgs.nixlore.dev>
References: <197601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197601/commits/ab2fad060ea96e827a0a0cbfe815fe12294541d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pantheon/desktop/wingpanel-indicators/sound/default.nix     | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/pantheon/desktop/wingpanel-indicators/sound/default.nix b/pkgs/desktops/pantheon/desktop/wingpanel-indicators/sound/default.nix
index db09a48c1ff0..ca7ae07584ec 100644
--- a/pkgs/desktops/pantheon/desktop/wingpanel-indicators/sound/default.nix
+++ b/pkgs/desktops/pantheon/desktop/wingpanel-indicators/sound/default.nix
@@ -7,6 +7,7 @@
 , python3
 , ninja
 , vala
+, gnome-settings-daemon
 , gtk3
 , granite
 , wingpanel
@@ -38,6 +39,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
+    gnome-settings-daemon
     granite
     gtk3
     libcanberra-gtk3
