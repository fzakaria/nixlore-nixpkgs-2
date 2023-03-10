From: "Arjan Schrijver" <github@anymore.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] qtile: fix pulsevolume widget
Date: Fri, 10 Mar 2023 08:27:49 +0000
Message-ID: <220450.patch.fae831109185@nixpkgs.nixlore.dev>
In-Reply-To: <220450@nixpkgs.nixlore.dev>
References: <220450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220450/commits/fae831109185e5a2d0d78f1c7c62b36185b0657e
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/qtile/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/window-managers/qtile/default.nix b/pkgs/applications/window-managers/qtile/default.nix
index 1279397cccc2..71c7a63671c6 100644
--- a/pkgs/applications/window-managers/qtile/default.nix
+++ b/pkgs/applications/window-managers/qtile/default.nix
@@ -11,6 +11,7 @@
 , wayland
 , wlroots
 , xcbutilcursor
+, pulseaudio
 }:
 
 let
@@ -60,6 +61,7 @@ let
       pywayland
       pywlroots
       xkbcommon
+      pulseaudio
     ];
 
     buildInputs = [
