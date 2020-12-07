From: "Pacman99" <pachum99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-podcasts: add dependency gst-plugins-good This fixes "No decoder available for type 'application/x-id3'"
Date: Mon, 07 Dec 2020 20:00:26 +0000
Message-ID: <106277.patch.94ba22c1fa7c@nixpkgs.nixlore.dev>
In-Reply-To: <106277@nixpkgs.nixlore.dev>
References: <106277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106277/commits/94ba22c1fa7c649a7b7a19a745401664316e8501
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/gnome-podcasts/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/gnome-podcasts/default.nix b/pkgs/applications/audio/gnome-podcasts/default.nix
index cf3a8ae4197b..da51f105075a 100644
--- a/pkgs/applications/audio/gnome-podcasts/default.nix
+++ b/pkgs/applications/audio/gnome-podcasts/default.nix
@@ -55,6 +55,7 @@ rustPlatform.buildRustPackage rec {
     gst_all_1.gstreamer
     gst_all_1.gst-plugins-base
     gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-good
   ];
 
   # use Meson/Ninja phases
