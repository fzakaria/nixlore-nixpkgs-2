From: "Peter Collins" <peter.collins@discordapp.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Upgrade Teleport to 9.1.1
Date: Tue, 26 Apr 2022 16:01:58 +0000
Message-ID: <170441.patch.569b6fb43747@nixpkgs.nixlore.dev>
In-Reply-To: <170441@nixpkgs.nixlore.dev>
References: <170441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170441/commits/569b6fb43747e130fbf8beccf9afe07d8ed373b2
X-GitHub-Login: somethingnew2-0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/teleport/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/teleport/default.nix b/pkgs/servers/teleport/default.nix
index 14aa8632605c..3bdb4746c0d4 100644
--- a/pkgs/servers/teleport/default.nix
+++ b/pkgs/servers/teleport/default.nix
@@ -16,9 +16,9 @@ let
     owner = "gravitational";
     repo = "teleport";
     rev = "v${version}";
-    sha256 = "1w46pzfy552lxs368hylqlcb7fbh7ank3g9w0x9py54xq5mfy2ml";
+    sha256 = "1cldggbp5fx5ba43ibh171jb8k0b771ffzj60zirjjp04cdkkfrk";
   };
-  version = "9.0.4";
+  version = "9.1.1";
 
   roleTester = rustPlatform.buildRustPackage {
     name = "teleport-roletester";
