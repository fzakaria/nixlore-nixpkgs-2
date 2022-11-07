From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] heroic: Add cabextract for winetricks hacks
Date: Mon, 07 Nov 2022 20:07:15 +0000
Message-ID: <200076.patch.2528455a41c6@nixpkgs.nixlore.dev>
In-Reply-To: <200076@nixpkgs.nixlore.dev>
References: <200076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200076/commits/2528455a41c6f1a72ac75b3c6879879e5788bd2a
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some winetricks hacks need to extract .cab files, which requires the external
tool cabextract.
---
 pkgs/games/heroic/fhsenv.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/heroic/fhsenv.nix b/pkgs/games/heroic/fhsenv.nix
index 3f1a2a9b6007..d3625ad129b6 100644
--- a/pkgs/games/heroic/fhsenv.nix
+++ b/pkgs/games/heroic/fhsenv.nix
@@ -52,6 +52,7 @@ buildFHSUserEnv {
     alsa-lib
     alsa-plugins
     bash
+    cabextract
     cairo
     coreutils
     cups
