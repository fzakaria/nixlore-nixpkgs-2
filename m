From: "CrystalGamma" <dev@crystalgamma.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vlc: add libmodplug
Date: Fri, 29 Jul 2022 13:26:06 +0000
Message-ID: <183664.patch.64089a5a1b3f@nixpkgs.nixlore.dev>
In-Reply-To: <183664@nixpkgs.nixlore.dev>
References: <183664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183664/commits/64089a5a1b3fb5b9868d7a225c53dbf2b1063fa2
X-GitHub-Login: CrystalGamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables playback of tracker module formats such as MOD, S3M, XM and
others.
---
 pkgs/applications/video/vlc/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/video/vlc/default.nix b/pkgs/applications/video/vlc/default.nix
index 770fe2cea3ee..7fcf5f7a6b4a 100644
--- a/pkgs/applications/video/vlc/default.nix
+++ b/pkgs/applications/video/vlc/default.nix
@@ -31,6 +31,7 @@
 , libkate
 , libmad
 , libmatroska
+, libmodplug
 , libmtp
 , liboggz
 , libopus
@@ -122,6 +123,7 @@ stdenv.mkDerivation rec {
     libmad
     libmatroska
     libmtp
+    libmodplug
     liboggz
     libopus
     libplacebo
