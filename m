From: "Andy Richardson" <andy.john.richardson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update pkgs/applications/graphics/figma/default.nix
Date: Wed, 01 Sep 2021 14:01:49 +0000
Message-ID: <136387.patch.e2e11b5e761e@nixpkgs.nixlore.dev>
In-Reply-To: <136387@nixpkgs.nixlore.dev>
References: <136387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136387/commits/e2e11b5e761efcc0808845df63857274724ef56b
X-GitHub-Login: andyrichardson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/graphics/figma/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/figma/default.nix b/pkgs/applications/graphics/figma/default.nix
index 83e56c31df4c..56bfa4d82034 100644
--- a/pkgs/applications/graphics/figma/default.nix
+++ b/pkgs/applications/graphics/figma/default.nix
@@ -1,7 +1,8 @@
 { pkgs, lib
 # Specify any font packages to include
 # e.g. figma.override { fonts = [ noto-fonts fira-code ]; }
-, fonts ? [ ], ... }:
+, fonts ? [ ]
+}:
 
 with pkgs;
 let
