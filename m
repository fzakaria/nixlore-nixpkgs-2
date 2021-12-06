From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/audio/pamix/default.nix
Date: Mon, 06 Dec 2021 09:18:43 +0000
Message-ID: <148945.patch.b48d89d3270e@nixpkgs.nixlore.dev>
In-Reply-To: <148945@nixpkgs.nixlore.dev>
References: <148945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148945/commits/b48d89d3270ed9c662394c3ddf23995e3ea4f0a2
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jörg Thalheim <Mic92@users.noreply.github.com>
---
 pkgs/applications/audio/pamix/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/pamix/default.nix b/pkgs/applications/audio/pamix/default.nix
index 869469944a8e..4a2ad9ab779e 100644
--- a/pkgs/applications/audio/pamix/default.nix
+++ b/pkgs/applications/audio/pamix/default.nix
@@ -14,8 +14,7 @@ stdenv.mkDerivation rec {
   };
 
   patches = [
-    # Fix pending upstream inclusion for ncurses-6.3 support:
-    #  https://github.com/patroclos/PAmix/pull/73
+    # ncurses-6.3 support, included in next release
     (fetchpatch {
       name = "ncurses-6.3-p1.patch";
       url = "https://github.com/patroclos/PAmix/commit/3400b9c048706c572373e4617b4d5fcdb8dd2505.patch";
