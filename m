From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] obs-studio: 28.0.3 -> 28.1.2
Date: Fri, 11 Nov 2022 03:44:52 +0000
Message-ID: <200639.patch.7f2222bc9fb3@nixpkgs.nixlore.dev>
In-Reply-To: <200639@nixpkgs.nixlore.dev>
References: <200639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200639/commits/7f2222bc9fb353c0f3e45ff0c401dcb1b4bfbdbd
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/obs-studio/28.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/28.nix b/pkgs/applications/video/obs-studio/28.nix
index edf40b14879c..6a6f688bec0b 100644
--- a/pkgs/applications/video/obs-studio/28.nix
+++ b/pkgs/applications/video/obs-studio/28.nix
@@ -7,8 +7,8 @@
 } @ args:
 
 callPackage ./generic.nix (args // {
-  version = "28.0.3";
-  sha256 = "sha256-+4H1BjEgxqkAEvRyr2Tg3wXutnMvlYQEdT5jz644fMA=";
+  version = "28.1.2";
+  sha256 = "sha256-M5UEOtdzXBVY0UGfwWx3MsM28bJ1EcVPl8acWXWV0lg=";
   extraPatches = [ ./Provide-runtime-plugin-destination-as-relative-path.patch ];
   extraBuildInputs = [
     libajantv2
