From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adom: mark broken
Date: Sat, 01 Oct 2022 01:04:44 +0000
Message-ID: <193803.patch.5a012749d5c5@nixpkgs.nixlore.dev>
In-Reply-To: <193803@nixpkgs.nixlore.dev>
References: <193803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193803/commits/5a012749d5c57caf20e8fd89901d18ac9bbcd56c
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/adom/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/adom/default.nix b/pkgs/games/adom/default.nix
index b40a608412ef..bef9d1b42d32 100644
--- a/pkgs/games/adom/default.nix
+++ b/pkgs/games/adom/default.nix
@@ -55,5 +55,6 @@ stdenv.mkDerivation rec {
 
     # Please, notify me (smironov) if you need the x86 version
     platforms = ["x86_64-linux"];
+    broken = true; # at 2022-09-30, failed download.
   };
 }
