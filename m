From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frogatto: mark broken
Date: Mon, 27 Feb 2023 21:18:01 +0000
Message-ID: <218678.patch.0118035db62b@nixpkgs.nixlore.dev>
In-Reply-To: <218678@nixpkgs.nixlore.dev>
References: <218678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218678/commits/0118035db62b366b33b0f4d796145ef75a71ce9d
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/frogatto/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/frogatto/default.nix b/pkgs/games/frogatto/default.nix
index e141b68e88d3..7a75149b0e61 100644
--- a/pkgs/games/frogatto/default.nix
+++ b/pkgs/games/frogatto/default.nix
@@ -39,5 +39,7 @@ in buildEnv {
     license = with licenses; [ cc-by-30 unfree ];
     platforms = platforms.linux;
     maintainers = with maintainers; [ astro ];
+    # error: std::bind2nd is deprecated: use std::bind instead
+    broken = true; # At 2023-02-27
   };
 }
