From: "L3af" <L3afMeAlon3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tsukae: remove platform specifics
Date: Fri, 07 May 2021 11:52:39 +0000
Message-ID: <122020.patch.62d2d1953e6b@nixpkgs.nixlore.dev>
In-Reply-To: <122020@nixpkgs.nixlore.dev>
References: <122020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122020/commits/62d2d1953e6bc4549883b11c1ff22728dfbfbbe4
X-GitHub-Login: L3afMe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/misc/tsukae/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/misc/tsukae/default.nix b/pkgs/applications/misc/tsukae/default.nix
index a1670f4b88d5..f4ebaa41efb0 100644
--- a/pkgs/applications/misc/tsukae/default.nix
+++ b/pkgs/applications/misc/tsukae/default.nix
@@ -21,6 +21,5 @@ buildGoModule rec {
     license = licenses.mit;
     mainProgram = pname;
     maintainers = with maintainers; [ l3af ];
-    platforms = platforms.linux ++ platforms.darwin;
   };
 }
