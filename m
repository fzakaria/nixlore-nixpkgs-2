From: "Euan Kemp" <euank@euank.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] pkgs/dropbox: include version in store path
Date: Thu, 12 Aug 2021 06:40:23 +0000
Message-ID: <133591.patch.8a590ba7dc66@nixpkgs.nixlore.dev>
In-Reply-To: <133591@nixpkgs.nixlore.dev>
References: <133591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133591/commits/8a590ba7dc6686c88ceb92531a19ed43ad64e45a
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/dropbox/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/dropbox/default.nix b/pkgs/applications/networking/dropbox/default.nix
index 845d0f2779c2..ede45fe76dd0 100644
--- a/pkgs/applications/networking/dropbox/default.nix
+++ b/pkgs/applications/networking/dropbox/default.nix
@@ -30,7 +30,7 @@ let
 in
 
 buildFHSUserEnv {
-  name = "dropbox";
+  name = "dropbox-${version}";
 
   targetPkgs = pkgs: with pkgs; with xorg; [
     libICE libSM libX11 libXcomposite libXdamage libXext libXfixes libXrender
