From: "Emil \"AngryAnt\" Johansen" <git@eej.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] avalonia-ilspy: fix copyDesktopItems use missing from initial review
Date: Mon, 15 Aug 2022 09:48:03 +0000
Message-ID: <186774.patch.a99d6e2556f9@nixpkgs.nixlore.dev>
In-Reply-To: <186774@nixpkgs.nixlore.dev>
References: <186774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186774/commits/a99d6e2556f984ce5a75ec2dbe051a0804dbe635
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/avalonia-ilspy/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/avalonia-ilspy/default.nix b/pkgs/applications/misc/avalonia-ilspy/default.nix
index 7defa48a8f6f..7b18bcb3529c 100644
--- a/pkgs/applications/misc/avalonia-ilspy/default.nix
+++ b/pkgs/applications/misc/avalonia-ilspy/default.nix
@@ -88,6 +88,7 @@ stdenv.mkDerivation rec {
       "assembly"
     ];
   };
+  desktopItems = [ desktopItem ];
 
   meta = with lib; {
     description = ".NET assembly browser and decompiler";
