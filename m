From: "Lite Ye" <yelite958@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add libappindicator to the build inputs of tauon
Date: Sun, 23 Apr 2023 02:23:44 +0000
Message-ID: <227728.patch.f37fc7adaea6@nixpkgs.nixlore.dev>
In-Reply-To: <227728@nixpkgs.nixlore.dev>
References: <227728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227728/commits/f37fc7adaea6434b12a7179ab644c95b0f562d63
X-GitHub-Login: yelite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/tauon/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/audio/tauon/default.nix b/pkgs/applications/audio/tauon/default.nix
index 427c1e9e5dca..e5f32291f4e0 100644
--- a/pkgs/applications/audio/tauon/default.nix
+++ b/pkgs/applications/audio/tauon/default.nix
@@ -10,6 +10,7 @@
 , gobject-introspection
 , gtk3
 , kissfft
+, libappindicator
 , libnotify
 , libsamplerate
 , libvorbis
@@ -73,6 +74,7 @@ stdenv.mkDerivation rec {
     flac
     gobject-introspection
     gtk3
+    libappindicator
     libnotify
     libopenmpt
     librsvg
