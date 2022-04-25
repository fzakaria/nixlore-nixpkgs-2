From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/21] libinput: add freedesktop team to maintainers
Date: Mon, 25 Apr 2022 16:17:41 +0000
Message-ID: <170284.patch.b7877574ed6b@nixpkgs.nixlore.dev>
In-Reply-To: <170284@nixpkgs.nixlore.dev>
References: <170284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170284/commits/b7877574ed6b4c414ca595644e469f838523ee85
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1e144d4d087eb9d751e6a776aafa6b08c34cf331)
---
 pkgs/development/libraries/libinput/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libinput/default.nix b/pkgs/development/libraries/libinput/default.nix
index d34d50b19e3d..30919baf5c04 100644
--- a/pkgs/development/libraries/libinput/default.nix
+++ b/pkgs/development/libraries/libinput/default.nix
@@ -121,6 +121,6 @@ stdenv.mkDerivation rec {
     homepage = "https://www.freedesktop.org/wiki/Software/libinput/";
     license = licenses.mit;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ codyopel ];
+    maintainers = with maintainers; [ codyopel ] ++ teams.freedesktop.members;
   };
 }
