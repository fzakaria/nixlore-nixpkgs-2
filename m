From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nodePackages.postcss-cli: add Luflosi as maintainer
Date: Fri, 01 Apr 2022 11:01:27 +0000
Message-ID: <166804.patch.9dc7fafa4204@nixpkgs.nixlore.dev>
In-Reply-To: <166804@nixpkgs.nixlore.dev>
References: <166804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166804/commits/9dc7fafa420430bd5b3cd19e5079af7d8c255bf6
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
index 07ed3d19e4eb..ec995bad5ae6 100644
--- a/pkgs/development/node-packages/default.nix
+++ b/pkgs/development/node-packages/default.nix
@@ -349,7 +349,10 @@ let
           inherit (self) postcss-cli;
         };
       };
-      meta.mainProgram = "postcss";
+      meta = {
+        mainProgram = "postcss";
+        maintainers = with lib.maintainers; [ Luflosi ];
+      };
     };
 
     prisma = super.prisma.override rec {
