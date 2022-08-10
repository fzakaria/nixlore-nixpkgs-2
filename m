From: "Emil \"AngryAnt\" Johansen" <git@eej.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] avalonia-ilspy: fix copyDesktopItems use missing from initial review
Date: Wed, 10 Aug 2022 08:26:21 +0000
Message-ID: <185872.patch.b0395e6af47a@nixpkgs.nixlore.dev>
In-Reply-To: <185872@nixpkgs.nixlore.dev>
References: <185872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185872/commits/b0395e6af47aa977568258336eda34c41aeed286
X-GitHub-Login: AngryAnt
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
