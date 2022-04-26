From: "Julio Tain Sueiras" <juliosueiras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] Removed trailing whitespace
Date: Tue, 26 Apr 2022 16:27:57 +0000
Message-ID: <170443.patch.cb0c36313b67@nixpkgs.nixlore.dev>
In-Reply-To: <170443@nixpkgs.nixlore.dev>
References: <170443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170443/commits/cb0c36313b67c0524f2e6028efa0ee5c9f0615cf
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/ue5/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/games/ue5/default.nix b/pkgs/games/ue5/default.nix
index db1375ed8fbf..99ac6cec1c2f 100644
--- a/pkgs/games/ue5/default.nix
+++ b/pkgs/games/ue5/default.nix
@@ -41,7 +41,6 @@ in stdenv.mkDerivation rec {
     name = "${sourceRoot}.zip";
     url = "https://github.com/EpicGames/UnrealEngine/releases/tag/${version}-release";
     sha256 = "1v2rlq8fv95lk4g6r0a4yx47wz9y1ygas1pq71wf4df4y865nm09";
-    
   };
 
   buildInputs = [ dotnetPackages.Nuget ];
