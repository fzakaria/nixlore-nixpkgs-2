From: "Thomas Friese" <tasmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix
Date: Mon, 15 Jun 2020 09:59:20 +0000
Message-ID: <90461.patch.9b4a298d0b1e@nixpkgs.nixlore.dev>
In-Reply-To: <90461@nixpkgs.nixlore.dev>
References: <90461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90461/commits/9b4a298d0b1ed3190742b5ee52adcb1f05c25a17
X-GitHub-Login: tasmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Philipp Mildenberger <philipp.mildenberger@student.uibk.ac.at>
---
 pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix
index 63743cd9d62f..78e63e2d3eb3 100644
--- a/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix
+++ b/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix
@@ -6,7 +6,7 @@ bitwig-studio1.overrideAttrs (oldAttrs: rec {
 
   src = fetchurl {
     url = "https://downloads.bitwig.com/stable/${version}/bitwig-studio-${version}.deb";
-    sha256 = "0lcqm4hbkz2d0dmh4ljix0r9cpqpqnjldm3r7f6dg54pcyr9s9c2";
+    sha256 = "10zb78n75nbriyjah0m3syv3rv7qwbmj590z24hss7lifa3rs784";
   };
 
   buildInputs = oldAttrs.buildInputs ++ [ xorg.libXtst ];
