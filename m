From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] electron_23: don't make it the default for every package
Date: Mon, 06 Mar 2023 10:43:42 +0000
Message-ID: <219816.patch.38831362b3eb@nixpkgs.nixlore.dev>
In-Reply-To: <219816@nixpkgs.nixlore.dev>
References: <219816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219816/commits/38831362b3ebbb4d6f68deeb7bf0e1e4ec6bfe93
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/electron/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/electron/default.nix b/pkgs/development/tools/electron/default.nix
index ae1a158ec11a..ae7d8fbc7bcb 100644
--- a/pkgs/development/tools/electron/default.nix
+++ b/pkgs/development/tools/electron/default.nix
@@ -24,7 +24,7 @@ let
 in
 rec {
 
-  electron = electron_23;
+  electron = electron_22;
 
   electron_9 = mkElectron "9.4.4" {
     x86_64-linux = "781d6ca834d415c71078e1c2c198faba926d6fce19e31448bbf4450869135450";
