From: "Sebastian Mandrean" <sebastian.mandrean@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] svtplay-dl: Enable on macOS as well
Date: Tue, 24 Nov 2020 15:41:37 +0000
Message-ID: <104777.patch.18fab62368ac@nixpkgs.nixlore.dev>
In-Reply-To: <104777@nixpkgs.nixlore.dev>
References: <104777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104777/commits/18fab62368acb6f28b11cb2f37bf77ada0aa60c4
X-GitHub-Login: mandrean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/svtplay-dl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/svtplay-dl/default.nix b/pkgs/tools/misc/svtplay-dl/default.nix
index b420e470fdda..4bcbfb386c81 100644
--- a/pkgs/tools/misc/svtplay-dl/default.nix
+++ b/pkgs/tools/misc/svtplay-dl/default.nix
@@ -45,7 +45,7 @@ in stdenv.mkDerivation rec {
     homepage = "https://github.com/spaam/svtplay-dl";
     description = "Command-line tool to download videos from svtplay.se and other sites";
     license = licenses.mit;
-    platforms = stdenv.lib.platforms.linux;
+    platforms = stdenv.lib.platforms.unix;
     maintainers = [ maintainers.rycee ];
   };
 }
