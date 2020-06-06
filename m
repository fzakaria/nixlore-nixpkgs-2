From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Apply suggestions from code review
Date: Sat, 06 Jun 2020 10:41:51 +0000
Message-ID: <89623.patch.b73c99ba14be@nixpkgs.nixlore.dev>
In-Reply-To: <89623@nixpkgs.nixlore.dev>
References: <89623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89623/commits/b73c99ba14beaef73c2f5526791180f3c8f39d13
X-GitHub-Login: nixypanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index c460ce5c32ca..df2542b055c1 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -206,7 +206,7 @@ in rec {
   onedark-theme = mkDerivation {
     pluginName = "onedark-theme";
     version = "unstable-2020-06-07";
-    src = pkgs.fetchFromGitHub {
+    src = fetchFromGitHub {
       owner = "odedlaz";
       repo = "tmux-onedark-theme";
       rev = "3607ef889a47dd3b4b31f66cda7f36da6f81b85c";
@@ -214,7 +214,6 @@ in rec {
     };
   };
 
-
   pain-control = mkDerivation {
     pluginName = "pain-control";
     version = "unstable-2020-02-18";
