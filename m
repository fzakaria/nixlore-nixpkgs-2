From: "Dennis Gosnell" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/30] hedgewars: mark broken
Date: Tue, 09 Aug 2022 07:30:50 +0000
Message-ID: <185755.patch.60f7d2774145@nixpkgs.nixlore.dev>
In-Reply-To: <185755@nixpkgs.nixlore.dev>
References: <185755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185755/commits/60f7d2774145a52a0292f3b8f38d0432d487148b
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/hedgewars/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/hedgewars/default.nix b/pkgs/games/hedgewars/default.nix
index 7ea8257e192a..5173cdbd60b0 100644
--- a/pkgs/games/hedgewars/default.nix
+++ b/pkgs/games/hedgewars/default.nix
@@ -107,5 +107,7 @@ stdenv.mkDerivation rec {
        all movement on the battlefield has ceased).'';
     maintainers = with maintainers; [ kragniz fpletz ];
     inherit (fpc.meta) platforms;
+    # https://github.com/NixOS/nixpkgs/pull/185755#issuecomment-1219024584
+    broken = true;
   };
 }
