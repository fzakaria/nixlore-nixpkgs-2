From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/28] starship: use promptInit
Date: Mon, 25 Jan 2021 12:11:21 +0000
Message-ID: <110762.patch.9d1299a1f13b@nixpkgs.nixlore.dev>
In-Reply-To: <110762@nixpkgs.nixlore.dev>
References: <110762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110762/commits/9d1299a1f13b7536431a6cacc891b9f5dee591cf
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/starship/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/starship/default.nix b/pkgs/tools/misc/starship/default.nix
index e98caa008895..d2fcd9ae84c3 100644
--- a/pkgs/tools/misc/starship/default.nix
+++ b/pkgs/tools/misc/starship/default.nix
@@ -41,7 +41,7 @@ rustPlatform.buildRustPackage rec {
       echo 'if [[ $TERM != "dumb" && (-z $INSIDE_EMACS || $INSIDE_EMACS == "vterm") ]]; then'
       $out/bin/starship init ${sh}
       echo fi
-    ) > $interactiveShellInit_${sh}
+    ) > $promptInit_${sh}
 
   '') shells;
 
