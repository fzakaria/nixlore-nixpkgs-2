From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vkdt: add meta.platforms & meta.broken
Date: Sun, 15 Jan 2023 00:17:16 +0000
Message-ID: <210795.patch.f761feb05817@nixpkgs.nixlore.dev>
In-Reply-To: <210795@nixpkgs.nixlore.dev>
References: <210795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210795/commits/f761feb05817a13d9db2863b88707ea0289fbbf3
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/vkdt/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/graphics/vkdt/default.nix b/pkgs/applications/graphics/vkdt/default.nix
index 0be17708f411..38b4bdee2a13 100644
--- a/pkgs/applications/graphics/vkdt/default.nix
+++ b/pkgs/applications/graphics/vkdt/default.nix
@@ -66,5 +66,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/hanatos/vkdt";
     license = licenses.bsd2;
     maintainers = with maintainers; [ paperdigits ];
+    platforms = platforms.linux;
+    broken = stdenv.isAarch64;
   };
 }
