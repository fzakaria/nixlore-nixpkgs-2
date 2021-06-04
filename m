From: "seb314" <sebastian.bachem@tum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] matrix-commander: gpl3Only => gpl3Plus
Date: Fri, 04 Jun 2021 16:02:50 +0000
Message-ID: <125700.patch.7ea05ea25a46@nixpkgs.nixlore.dev>
In-Reply-To: <125700@nixpkgs.nixlore.dev>
References: <125700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125700/commits/7ea05ea25a4689b62568aae5e9152fa7d2e2a077
X-GitHub-Login: seb314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the matrix-commander license has now been updated to gpl3Plus,
see
https://github.com/8go/matrix-commander/issues/29#issuecomment-847912367
https://github.com/8go/matrix-commander/blob/master/matrix-commander.py#L657
https://github.com/8go/matrix-commander/blob/7a87b8152bd25e53e560927eabb737d8a937a345/matrix-commander.py#L657
---
 .../networking/instant-messengers/matrix-commander/default.nix  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/matrix-commander/default.nix b/pkgs/applications/networking/instant-messengers/matrix-commander/default.nix
index 71f98bc08a6e..99744ea7c46f 100644
--- a/pkgs/applications/networking/instant-messengers/matrix-commander/default.nix
+++ b/pkgs/applications/networking/instant-messengers/matrix-commander/default.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation {
   meta = with lib; {
     description = "Simple but convenient CLI-based Matrix client app for sending and receiving";
     homepage = "https://github.com/8go/matrix-commander";
-    license = licenses.gpl3Only;
+    license = licenses.gpl3Plus;
     platforms = platforms.linux;
     maintainers = [ maintainers.seb314 ];
   };
