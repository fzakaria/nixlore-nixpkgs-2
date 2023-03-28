From: "Arjan Schrijver" <github@anymore.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] qtile: fix pulsevolume widget
Date: Tue, 28 Mar 2023 00:54:13 +0000
Message-ID: <223464.patch.d2e8fce9daf9@nixpkgs.nixlore.dev>
In-Reply-To: <223464@nixpkgs.nixlore.dev>
References: <223464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223464/commits/d2e8fce9daf96c5c17b14c9bbe1f49366b77bdc5
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fae831109185e5a2d0d78f1c7c62b36185b0657e)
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
