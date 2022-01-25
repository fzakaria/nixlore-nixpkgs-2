From: "Andy Chun @noneucat" <andy@lolc.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kooha: add videocrop and pipewire gst plugins to buildInputs
Date: Tue, 25 Jan 2022 20:25:52 +0000
Message-ID: <156761.patch.220c4a2f6218@nixpkgs.nixlore.dev>
In-Reply-To: <156761@nixpkgs.nixlore.dev>
References: <156761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156761/commits/220c4a2f62181007045090480a7df59bdab73456
X-GitHub-Login: fx-chun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/kooha/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/video/kooha/default.nix b/pkgs/applications/video/kooha/default.nix
index f5be86647390..519ad71a1566 100644
--- a/pkgs/applications/video/kooha/default.nix
+++ b/pkgs/applications/video/kooha/default.nix
@@ -12,6 +12,7 @@
 , librsvg
 , meson
 , ninja
+, pipewire
 , pkg-config
 , python3
 , rustPlatform
@@ -55,6 +56,8 @@ stdenv.mkDerivation rec {
     gobject-introspection
     gst_all_1.gstreamer
     gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    pipewire
     gtk4
     libadwaita
     libpulseaudio
