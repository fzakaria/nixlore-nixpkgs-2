From: "Jakob Klepp" <jakob-nixos@truh.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/plantuml-server: use graphviz instead of graphviz_2_32
Date: Sat, 23 Oct 2021 15:58:00 +0000
Message-ID: <142672.patch.5d5a5fce909a@nixpkgs.nixlore.dev>
In-Reply-To: <142672@nixpkgs.nixlore.dev>
References: <142672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142672/commits/5d5a5fce909a3251312192c49d99837fa809ac29
X-GitHub-Login: truh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The plantuml package made this change as well

https://github.com/NixOS/nixpkgs/pull/123108/commits/e785e1b24be254cc4cd9efe7717b6d248691faed
---
 nixos/modules/services/web-apps/plantuml-server.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/plantuml-server.nix b/nixos/modules/services/web-apps/plantuml-server.nix
index 5ac3bc5226b2..f4bf43f56b98 100644
--- a/nixos/modules/services/web-apps/plantuml-server.nix
+++ b/nixos/modules/services/web-apps/plantuml-server.nix
@@ -58,8 +58,8 @@ in
 
       graphvizPackage = mkOption {
         type = types.package;
-        default = pkgs.graphviz_2_32;
-        defaultText = literalExpression "pkgs.graphviz_2_32";
+        default = pkgs.graphviz;
+        defaultText = literalExpression "pkgs.graphviz";
         description = "Package containing the dot executable.";
       };
 
