From: "Stefan Junker" <mail@stefanjunker.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] fixup! wezterm: add licenses and install other files
Date: Tue, 15 Dec 2020 18:40:14 +0000
Message-ID: <106976.patch.72dda30a5ae3@nixpkgs.nixlore.dev>
In-Reply-To: <106976@nixpkgs.nixlore.dev>
References: <106976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106976/commits/72dda30a5ae30d7860f1d61b1ba392d112ad4d95
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/terminal-emulators/wezterm/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
index ff4c45d979f4..8f71d438c946 100644
--- a/pkgs/applications/terminal-emulators/wezterm/default.nix
+++ b/pkgs/applications/terminal-emulators/wezterm/default.nix
@@ -78,7 +78,6 @@ rustPlatform.buildRustPackage {
     install -Dm644 assets/icon/terminal.png $out/usr/share/icons/hicolor/128x128/apps/org.wezfurlong.wezterm.png
     install -Dm644 assets/wezterm.desktop $out/usr/share/applications/org.wezfurlong.wezterm.desktop
     install -Dm644 assets/wezterm.appdata.xml $out/usr/share/metainfo/org.wezfurlong.wezterm.appdata.xml
-    )
 
     runHook postInstall
   '';
