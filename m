From: "Peter Collins" <peter.collins@discordapp.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Upgrade Teleport to 9.0.4
Date: Tue, 26 Apr 2022 16:01:57 +0000
Message-ID: <170441.patch.6d712867f137@nixpkgs.nixlore.dev>
In-Reply-To: <170441@nixpkgs.nixlore.dev>
References: <170441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170441/commits/6d712867f137e90cfb3a1f19f85f55be56fb001f
X-GitHub-Login: somethingnew2-0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/teleport/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/teleport/default.nix b/pkgs/servers/teleport/default.nix
index 9f1348fff19f..14aa8632605c 100644
--- a/pkgs/servers/teleport/default.nix
+++ b/pkgs/servers/teleport/default.nix
@@ -16,9 +16,9 @@ let
     owner = "gravitational";
     repo = "teleport";
     rev = "v${version}";
-    sha256 = "sha256-ir2NMNIjSpv7l6dVNHczARg6b+doFofinsJy1smEC7o=";
+    sha256 = "1w46pzfy552lxs368hylqlcb7fbh7ank3g9w0x9py54xq5mfy2ml";
   };
-  version = "8.1.3";
+  version = "9.0.4";
 
   roleTester = rustPlatform.buildRustPackage {
     name = "teleport-roletester";
@@ -39,8 +39,8 @@ let
   webassets = fetchFromGitHub {
     owner = "gravitational";
     repo = "webassets";
-    rev = "ea3c67c941c56cfb6c228612e88100df09fb6f9c";
-    sha256 = "sha256-oKvDXkxA73IJOi+ciBFVLkYcmeRUsTC+3rcYf64vDoY=";
+    rev = "67e608db77300d8a6cb17709be67f12c1d3271c3";
+    sha256 = "0h896nawksva7na5a9zg35sw9ghv7vjm4as4971rb2wdcrfa72m3";
   };
 in
 buildGoModule rec {
