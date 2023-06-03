From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.acm-terminal: 20230215.414 -> 20230601.1326
Date: Sat, 03 Jun 2023 06:32:31 +0000
Message-ID: <235710.patch.0cad02d6da92@nixpkgs.nixlore.dev>
In-Reply-To: <235710@nixpkgs.nixlore.dev>
References: <235710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235710/commits/0cad02d6da928e86307df9095c1b0a7d7f696d54
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/manual-packages/acm-terminal/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/acm-terminal/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/acm-terminal/default.nix
index 8aadb0867c32..bac7de0fea35 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/acm-terminal/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/acm-terminal/default.nix
@@ -8,17 +8,17 @@
 }:
 
 let
-  rev = "321e05fc0398a6159925b858f46608ea07ef269e";
+  rev = "0dbbd7f401da1bedd1a9146df6127233d601435b";
 in
 melpaBuild {
   pname = "acm-terminal";
-  version = "20230215.414"; # 4:14 UTC
+  version = "20230601.1326"; # 13:26 UTC
 
   src = fetchFromGitHub {
     owner = "twlz0ne";
     repo = "acm-terminal";
     inherit rev;
-    sha256 = "sha256-Flw07EwH9z0E3tqXs4mStICJmoHfp60ALrP1GmUmeuU=";
+    sha256 = "sha256-Opouy9A6z0YUT1zxZq1yHx+r/hwNE93JDwfa1fMWNgc=";
   };
 
   commit = rev;
