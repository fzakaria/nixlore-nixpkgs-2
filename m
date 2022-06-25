From: "Samuel Tam" <heiyiutam@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vlc: add libplacebo as dependency
Date: Sat, 25 Jun 2022 18:05:23 +0000
Message-ID: <179050.patch.c3d58e6f32ae@nixpkgs.nixlore.dev>
In-Reply-To: <179050@nixpkgs.nixlore.dev>
References: <179050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179050/commits/c3d58e6f32aee3264b87c21af227afd52ae7a478
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/vlc/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/video/vlc/default.nix b/pkgs/applications/video/vlc/default.nix
index 700730a57fc9..770fe2cea3ee 100644
--- a/pkgs/applications/video/vlc/default.nix
+++ b/pkgs/applications/video/vlc/default.nix
@@ -34,6 +34,7 @@
 , libmtp
 , liboggz
 , libopus
+, libplacebo
 , libpulseaudio
 , libraw1394
 , librsvg
@@ -123,6 +124,7 @@ stdenv.mkDerivation rec {
     libmtp
     liboggz
     libopus
+    libplacebo
     libpulseaudio
     libraw1394
     librsvg
