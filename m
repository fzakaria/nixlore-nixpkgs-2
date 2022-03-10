From: "marius david" <marius@mariusdavid.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/24] funkin: fix compilation
Date: Thu, 10 Mar 2022 17:34:23 +0000
Message-ID: <163583.patch.7a5cdc12bd45@nixpkgs.nixlore.dev>
In-Reply-To: <163583@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583/commits/7a5cdc12bd4551680583639a446602f2f468b976
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/funkin/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/games/funkin/default.nix b/pkgs/games/funkin/default.nix
index e8eb5cfa65ec..549ac01b1667 100644
--- a/pkgs/games/funkin/default.nix
+++ b/pkgs/games/funkin/default.nix
@@ -37,12 +37,6 @@ stdenv.mkDerivation rec {
       url = "https://github.com/ninjamuffin99/Funkin/pull/941/commits/996c9b6d89bf4447b1f39390bb6e8fb7d6a8c37c.patch";
       sha256 = "1m5b47y2pbdwdk5dsvgivq8705cz95n8imdckyg3r9jazhkrvh6k";
     })
-    # Fix link opening
-    (fetchpatch {
-      name = "Makes-the-donation-button-actually-work-on-Linux.patch";
-      url = "https://github.com/ninjamuffin99/Funkin/pull/172.patch";
-      sha256 = "1491fw52j5am5bg02v05y82njbdj1aqqdidxz36i4g6kcdy2x2iz";
-    })
   ];
 
   postPatch = ''
