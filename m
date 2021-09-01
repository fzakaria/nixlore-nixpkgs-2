From: "Andy Richardson" <andy.john.richardson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update pkgs/applications/graphics/figma/default.nix
Date: Wed, 01 Sep 2021 14:01:50 +0000
Message-ID: <136387.patch.2e3b206f123c@nixpkgs.nixlore.dev>
In-Reply-To: <136387@nixpkgs.nixlore.dev>
References: <136387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136387/commits/2e3b206f123cedd04e59f741c3bd13850d7e4f7f
X-GitHub-Login: andyrichardson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/graphics/figma/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/graphics/figma/default.nix b/pkgs/applications/graphics/figma/default.nix
index 56bfa4d82034..51e1fb00e60e 100644
--- a/pkgs/applications/graphics/figma/default.nix
+++ b/pkgs/applications/graphics/figma/default.nix
@@ -4,7 +4,6 @@
 , fonts ? [ ]
 }:
 
-with pkgs;
 let
   version = "0.8.1";
   # Figma executable.
