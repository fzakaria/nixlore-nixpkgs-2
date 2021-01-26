From: "Jakobu5" <32122722+Jakobu5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] change option type from string to lines
Date: Tue, 26 Jan 2021 14:36:12 +0000
Message-ID: <110860.patch.c84a3081f905@nixpkgs.nixlore.dev>
In-Reply-To: <110860@nixpkgs.nixlore.dev>
References: <110860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110860/commits/c84a3081f905e125cd765786d1c89b725b30554d
X-GitHub-Login: Jakobu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/grocy.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/grocy.nix b/nixos/modules/services/web-apps/grocy.nix
index 4cff4c2c1078..84ed520e8049 100644
--- a/nixos/modules/services/web-apps/grocy.nix
+++ b/nixos/modules/services/web-apps/grocy.nix
@@ -25,7 +25,7 @@ in {
     };
 
     nginx.securityHeaders = mkOption {
-      type = types.str;
+      type = types.lines;
       default = ''
         add_header Referrer-Policy no-referrer;
         add_header X-Content-Type-Options nosniff;
