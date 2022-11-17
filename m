From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] dwarf-fortress,dwarf-fortress.dfhack: add ncfavier as maintainer
Date: Thu, 17 Nov 2022 00:11:19 +0000
Message-ID: <201568.patch.a515239b521f@nixpkgs.nixlore.dev>
In-Reply-To: <201568@nixpkgs.nixlore.dev>
References: <201568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201568/commits/a515239b521fe2fd4b0af5f4b93ef7e540ad5db4
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/dwarf-fortress/dfhack/default.nix | 2 +-
 pkgs/games/dwarf-fortress/game.nix           | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/dwarf-fortress/dfhack/default.nix b/pkgs/games/dwarf-fortress/dfhack/default.nix
index 2c4e4b6f4230..f54a0e1511df 100644
--- a/pkgs/games/dwarf-fortress/dfhack/default.nix
+++ b/pkgs/games/dwarf-fortress/dfhack/default.nix
@@ -166,6 +166,6 @@ in
       homepage = "https://github.com/DFHack/dfhack/";
       license = licenses.zlib;
       platforms = [ "x86_64-linux" "i686-linux" ];
-      maintainers = with maintainers; [ robbinch a1russell abbradar numinit ];
+      maintainers = with maintainers; [ robbinch a1russell abbradar numinit ncfavier ];
     };
   }
diff --git a/pkgs/games/dwarf-fortress/game.nix b/pkgs/games/dwarf-fortress/game.nix
index 42f2c6ed127b..7ce837b7b0b5 100644
--- a/pkgs/games/dwarf-fortress/game.nix
+++ b/pkgs/games/dwarf-fortress/game.nix
@@ -104,6 +104,6 @@ stdenv.mkDerivation {
     homepage = "https://www.bay12games.com/dwarves/";
     license = licenses.unfreeRedistributable;
     platforms = attrNames platforms;
-    maintainers = with maintainers; [ a1russell robbinch roconnor abbradar numinit shazow ];
+    maintainers = with maintainers; [ a1russell robbinch roconnor abbradar numinit shazow ncfavier ];
   };
 }
