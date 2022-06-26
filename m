From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update nixos/modules/services/backup/zrepl.nix
Date: Sun, 26 Jun 2022 12:46:19 +0000
Message-ID: <179189.patch.2a69871cb80d@nixpkgs.nixlore.dev>
In-Reply-To: <179189@nixpkgs.nixlore.dev>
References: <179189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179189/commits/2a69871cb80d360ce27160e527cb07a8c61d04cb
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/zrepl.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/zrepl.nix b/nixos/modules/services/backup/zrepl.nix
index a48c799d26aa..1b4216ed1714 100644
--- a/nixos/modules/services/backup/zrepl.nix
+++ b/nixos/modules/services/backup/zrepl.nix
@@ -15,9 +15,9 @@ in
 
       package = mkOption {
         type = types.package;
-        description = "Which package to use for zrepl";
         default = pkgs.zrepl;
         defaultText = literalExpression "pkgs.zrepl";
+        description = "Which package to use for zrepl";
       };
 
       settings = mkOption {
