From: "Derpford" <10187719+Derpford@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] semicolon!
Date: Fri, 17 Jul 2020 06:02:34 +0000
Message-ID: <93329.patch.d81ce3fece2a@nixpkgs.nixlore.dev>
In-Reply-To: <93329@nixpkgs.nixlore.dev>
References: <93329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93329/commits/d81ce3fece2a0d358333ffdb5d0f3bdbf593c09a
X-GitHub-Login: Derpford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/gzdoom/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/gzdoom/default.nix b/pkgs/games/gzdoom/default.nix
index bfeabdeca8c8..39adef5b705e 100644
--- a/pkgs/games/gzdoom/default.nix
+++ b/pkgs/games/gzdoom/default.nix
@@ -74,7 +74,7 @@ let
     
     postInstall = ''
       patchelf --set-rpath "${SDL2}/lib:${openal}/lib:${fluidsynth}/lib:${bzip2}/lib:${zlib}/lib:${libjpeg}/lib:${glibc}/lib:${gcc}/lib:${mpg123}/lib" $out/lib/gzdoom/gzdoom
-    ''
+    '';
 
     meta = with stdenv.lib; {
       homepage = "https://github.com/coelckers/gzdoom";
