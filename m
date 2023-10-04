From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] nushellPlugins: remove unnecessary let bindings
Date: Wed, 04 Oct 2023 08:23:43 +0000
Message-ID: <258961.patch.b3a5a0778f5c@nixpkgs.nixlore.dev>
In-Reply-To: <258961@nixpkgs.nixlore.dev>
References: <258961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258961/commits/b3a5a0778f5c2d1c9004eb6fb9098d256f9c64a5
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/nushell/plugins/formats.nix | 5 +----
 pkgs/shells/nushell/plugins/gstat.nix   | 5 +----
 2 files changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/shells/nushell/plugins/formats.nix b/pkgs/shells/nushell/plugins/formats.nix
index f55c8c5eae2a..dac2e4b14381 100644
--- a/pkgs/shells/nushell/plugins/formats.nix
+++ b/pkgs/shells/nushell/plugins/formats.nix
@@ -7,11 +7,8 @@
 , Foundation
 }:
 
-let
-  pname = "nushell_plugin_formats";
-in
 rustPlatform.buildRustPackage {
-  inherit pname;
+  pname = "nushell_plugin_formats";
   version = "0.85.0";
   src = nushell.src;
   cargoHash = "sha256-WS8VRpJnn/VWS7GUkGowFf51ifUx0SbEZzcoTfx2dp0=";
diff --git a/pkgs/shells/nushell/plugins/gstat.nix b/pkgs/shells/nushell/plugins/gstat.nix
index 589eda96b069..91730af6596b 100644
--- a/pkgs/shells/nushell/plugins/gstat.nix
+++ b/pkgs/shells/nushell/plugins/gstat.nix
@@ -7,11 +7,8 @@
 , Security
 }:
 
-let
-  pname = "nushell_plugin_gstat";
-in
 rustPlatform.buildRustPackage {
-  inherit pname;
+  pname = "nushell_plugin_gstat";
   version = "0.85.0";
   src = nushell.src;
   cargoHash = "sha256-6luY3SIRRd9vaY9KIJcj8Q974FW0LtAvRjVpdpzkdLo=";
