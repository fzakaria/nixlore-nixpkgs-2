From: "Paul Stadig" <paul@thoughtfull.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfce: enable playing sound with volume change
Date: Sun, 23 Jul 2023 23:32:52 +0000
Message-ID: <245114.patch.4731c75095bd@nixpkgs.nixlore.dev>
In-Reply-To: <245114@nixpkgs.nixlore.dev>
References: <245114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245114/commits/4731c75095bd21efdc0da2780a75e616a8cc856e
X-GitHub-Login: pjstadig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xfce/panel-plugins/xfce4-pulseaudio-plugin/default.nix      | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-pulseaudio-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-pulseaudio-plugin/default.nix
index 179a3672ab02..bc18e289817e 100644
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-pulseaudio-plugin/default.nix
+++ b/pkgs/desktops/xfce/panel-plugins/xfce4-pulseaudio-plugin/default.nix
@@ -3,6 +3,7 @@
 , automakeAddFlags
 , exo
 , gtk3
+, libcanberra
 , libpulseaudio
 , libnotify
 , libxfce4ui
@@ -32,6 +33,7 @@ mkXfceDerivation {
     glib
     gtk3
     keybinder3
+    libcanberra
     libnotify
     libpulseaudio
     libxfce4ui
