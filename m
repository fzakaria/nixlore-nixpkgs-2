From: "booklearner" <booklearner@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alps: fix default smtp port
Date: Sun, 06 Nov 2022 21:00:40 +0000
Message-ID: <199905.patch.59bd411df92d@nixpkgs.nixlore.dev>
In-Reply-To: <199905@nixpkgs.nixlore.dev>
References: <199905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199905/commits/59bd411df92d35958b00bd85fb70ddfa9dbb6370
X-GitHub-Login: booklearner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/alps.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/alps.nix b/nixos/modules/services/web-apps/alps.nix
index b171729fd0a3..b73cb82925d9 100644
--- a/nixos/modules/services/web-apps/alps.nix
+++ b/nixos/modules/services/web-apps/alps.nix
@@ -54,7 +54,7 @@ in {
     smtps = {
       port = mkOption {
         type = types.port;
-        default = 445;
+        default = 465;
         description = lib.mdDoc ''
           The SMTPS server port.
         '';
