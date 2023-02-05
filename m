From: "MaximilianGaedig" <mg@maximiliangaedig.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Remove whitespace
Date: Sun, 05 Feb 2023 13:36:29 +0000
Message-ID: <214747.patch.eaeddf868198@nixpkgs.nixlore.dev>
In-Reply-To: <214747@nixpkgs.nixlore.dev>
References: <214747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214747/commits/eaeddf868198ede9e40c621030c6545f028d2d2b
X-GitHub-Login: MaximilianGaedig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 353bf5a88525..30fc7ae47511 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27463,9 +27463,9 @@ with pkgs;
   netease-cloud-music-gtk = callPackage ../applications/audio/netease-cloud-music-gtk {
     inherit (darwin.apple_sdk.frameworks) Foundation SystemConfiguration;
   };
-  
+
   nonicons = callPackage ../data/fonts/nonicons { };
-  
+ 
   nordic = callPackage ../data/themes/nordic { };
 
   nordzy-cursor-theme = callPackage ../data/icons/nordzy-cursor-theme { };
