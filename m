From: "Tom" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/audio/spot/default.nix
Date: Sat, 18 Sep 2021 11:32:18 +0000
Message-ID: <138412.patch.a72cf113d8d6@nixpkgs.nixlore.dev>
In-Reply-To: <138412@nixpkgs.nixlore.dev>
References: <138412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138412/commits/a72cf113d8d6f8dbdb5ef8037702b2c31d90111f
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Artturi <Artturin@artturin.com>
---
 pkgs/applications/audio/spot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/spot/default.nix b/pkgs/applications/audio/spot/default.nix
index 5ffec66e1c4e..1d9165af2bfe 100644
--- a/pkgs/applications/audio/spot/default.nix
+++ b/pkgs/applications/audio/spot/default.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
     libpulseaudio
   ];
 
-  # Per https://github.com/xou816/spot/blob/2a591febcfa4b9690ea166097392d2a327cd0c60/README.md#L111 .
+  # https://github.com/xou816/spot/issues/313
   mesonBuildType = "release";
 
   postPatch = ''
