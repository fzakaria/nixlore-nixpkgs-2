From: "Delan Azabani" <delan@azabani.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osu-lazer: update description to mention osu-lazer-bin
Date: Thu, 29 Dec 2022 15:34:39 +0000
Message-ID: <208248.patch.c60a8f3fbae0@nixpkgs.nixlore.dev>
In-Reply-To: <208248@nixpkgs.nixlore.dev>
References: <208248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208248/commits/c60a8f3fbae08f80a4daac5a7088513406a85061
X-GitHub-Login: delan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/osu-lazer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/osu-lazer/default.nix b/pkgs/games/osu-lazer/default.nix
index 8ef6a14d9376..a633bfb9547b 100644
--- a/pkgs/games/osu-lazer/default.nix
+++ b/pkgs/games/osu-lazer/default.nix
@@ -77,7 +77,7 @@ buildDotnetModule rec {
   })];
 
   meta = with lib; {
-    description = "Rhythm is just a *click* away";
+    description = "Rhythm is just a *click* away (no score submission or multiplayer, see osu-lazer-bin)";
     homepage = "https://osu.ppy.sh";
     license = with licenses; [
       mit
