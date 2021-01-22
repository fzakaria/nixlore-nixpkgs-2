From: "Tristan Gosselin-Hane" <starcraft66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] multimc: add starcraft66 to maintainers
Date: Fri, 22 Jan 2021 06:15:20 +0000
Message-ID: <110439.patch.24667c0403f7@nixpkgs.nixlore.dev>
In-Reply-To: <110439@nixpkgs.nixlore.dev>
References: <110439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110439/commits/24667c0403f7c66fc141f34339847912f4bcb2e5
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/multimc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/multimc/default.nix b/pkgs/games/multimc/default.nix
index c2fb0b5d3312..81fc1b98f366 100644
--- a/pkgs/games/multimc/default.nix
+++ b/pkgs/games/multimc/default.nix
@@ -34,6 +34,6 @@ in mkDerivation rec {
     '';
     platforms = platforms.linux;
     license = licenses.lgpl21Plus;
-    maintainers = [ maintainers.cleverca22 ];
+    maintainers = with maintainers; [ cleverca22 starcraft66 ];
   };
 }
