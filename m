From: "Aaron Bieber" <aaron@bolddaemon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obsidian: 1.2.8 -> 1.3.3
Date: Wed, 24 May 2023 13:08:13 +0000
Message-ID: <233820.patch.2a63ae0fdda2@nixpkgs.nixlore.dev>
In-Reply-To: <233820@nixpkgs.nixlore.dev>
References: <233820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233820/commits/2a63ae0fdda24953b1563053b1977b56073e3a84
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://forum.obsidian.md/t/obsidian-release-v1-3/60251
---
 pkgs/applications/misc/obsidian/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/obsidian/default.nix b/pkgs/applications/misc/obsidian/default.nix
index a9914e4e28b9..74bf30ca0804 100644
--- a/pkgs/applications/misc/obsidian/default.nix
+++ b/pkgs/applications/misc/obsidian/default.nix
@@ -12,7 +12,7 @@
 let
   inherit (stdenv.hostPlatform) system;
   pname = "obsidian";
-  version = "1.2.8";
+  version = "1.3.3";
   appname = "Obsidian";
   meta = with lib; {
     description = "A powerful knowledge base that works on top of a local folder of plain text Markdown files";
@@ -25,7 +25,7 @@ let
   filename = if stdenv.isDarwin then "Obsidian-${version}-universal.dmg" else "obsidian-${version}.tar.gz";
   src = fetchurl {
     url = "https://github.com/obsidianmd/obsidian-releases/releases/download/v${version}/${filename}";
-    sha256 = if stdenv.isDarwin then "sha256-c01Oc20henVRTNFAuiRH5xkxFH8k0Cfd4Z+0t8iUPEg=" else "sha256-KG73QaDY5njFzGhjWtjFNucZRcLtRGTrIPgG0sdonQw=";
+    sha256 = if stdenv.isDarwin then "sha256-7CwZ7mY5bkUC4sTw17P2UuUh/3U/Fcs/l8sVNHDAMos=" else "sha256-+zBla0+kQqgYNMJdyaZY+GyorCA9OB6qal+IktCLg3U=";
   };
 
   icon = fetchurl {
