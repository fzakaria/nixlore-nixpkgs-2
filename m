From: "pinkcreeper100" <35699052+pinkcreeper100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add dev to mixer
Date: Mon, 22 May 2023 18:19:38 +0000
Message-ID: <233467.patch.5aa92623f2ee@nixpkgs.nixlore.dev>
In-Reply-To: <233467@nixpkgs.nixlore.dev>
References: <233467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233467/commits/5aa92623f2ee5b0613bcb4080749947cfd2438fd
X-GitHub-Login: aquifolly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

placeholder commit
---
 pkgs/games/srb2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/srb2/default.nix b/pkgs/games/srb2/default.nix
index c219643d8749..5274d6f47ff6 100644
--- a/pkgs/games/srb2/default.nix
+++ b/pkgs/games/srb2/default.nix
@@ -68,7 +68,7 @@ in
       "-DSRB2_ASSET_DIRECTORY=${assets}/share/srb2"
       "-DGME_INCLUDE_DIR=${libgme}/include"
       "-DOPENMPT_INCLUDE_DIR=${libopenmpt.dev}/include"
-      "-DSDL2_MIXER_INCLUDE_DIR=${SDL2_mixer}/include/SDL2"
+      "-DSDL2_MIXER_INCLUDE_DIR=${SDL2_mixer.dev}/include/SDL2"
       "-DSDL2_INCLUDE_DIR=${SDL2.dev}/include/SDL2"
     ];
 
