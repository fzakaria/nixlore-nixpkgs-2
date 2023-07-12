From: "Mostly Void" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] playwright-driver: 1.34.3 -> 1.36.0
Date: Wed, 12 Jul 2023 06:52:28 +0000
Message-ID: <243012.patch.a5767df5c879@nixpkgs.nixlore.dev>
In-Reply-To: <243012@nixpkgs.nixlore.dev>
References: <243012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243012/commits/a5767df5c8791e02812dfd24cae766bfcd74625c
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/playwright/driver.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/web/playwright/driver.nix b/pkgs/development/web/playwright/driver.nix
index 3ee02fe402ec..2817a5606573 100644
--- a/pkgs/development/web/playwright/driver.nix
+++ b/pkgs/development/web/playwright/driver.nix
@@ -30,15 +30,15 @@ let
     {
     pname = "playwright-driver";
     # run ./pkgs/development/python-modules/playwright/update.sh to update
-    version = "1.34.3";
+    version = "1.36.0";
 
     src = fetchurl {
       url = "https://playwright.azureedge.net/builds/driver/${filename}";
       sha256 = {
-        x86_64-linux = "1xh05v3yqa8gkwayhl4nffgjcnlakpyyi17hwzh0wqzrbwwn0cs8";
-        aarch64-linux = "18jxbmhiqda5pzrv6b3n7xi14xg4zvlh6sn7hc3b3hckl77vl933";
-        x86_64-darwin = "0fy5nxbvp1kxplavj832gxiznjqpvl0ww869hsfj0h1fibhly7cy";
-        aarch64-darwin = "11msl4pnmr8cmlw32xq2qvfz3g3fy0azvq134a47c0fnpj2gd5zl";
+        x86_64-linux = "1jasj25fbq6b72d4bq3prb9r57dsznkymvbjd5r1ybg50zsj9nj8";
+        aarch64-linux = "16n8d99s6xxj838z7hvr1azzk87k0h7x3jbkvswayb51dsqpv2aa";
+        x86_64-darwin = "0ln5qh7gk2b8g5wqyf98vrm4cgfbwqg2mq9wl5bpb6yqp4ybknv7";
+        aarch64-darwin = "07ww8vawbbzqfqkdd5n52lmnyd5nfpqh1a7zl2rphk9lnmvf94ga";
       }.${system} or throwSystem;
     };
 
