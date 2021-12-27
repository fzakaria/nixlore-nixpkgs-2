From: "uniquepointer" <uniquepointer@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zrythm: enable carla support
Date: Mon, 27 Dec 2021 23:06:24 +0000
Message-ID: <152390.patch.792251951d1b@nixpkgs.nixlore.dev>
In-Reply-To: <152390@nixpkgs.nixlore.dev>
References: <152390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152390/commits/792251951d1bbb3db4f99a08658401f67888e5da
X-GitHub-Login: uniquepointer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/zrythm/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/zrythm/default.nix b/pkgs/applications/audio/zrythm/default.nix
index 00af572215ee..8963cff4d12a 100644
--- a/pkgs/applications/audio/zrythm/default.nix
+++ b/pkgs/applications/audio/zrythm/default.nix
@@ -137,6 +137,7 @@ stdenv.mkDerivation rec {
     "-Denable_rtmidi=true"
     "-Denable_rtaudio=true"
     "-Denable_sdl=true"
+    "-Dcarla=enabled"
     "-Dmanpage=true"
     # "-Duser_manual=true" # needs sphinx-intl
     "-Dlsp_dsp=disabled"
