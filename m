From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/networking/ookla-speedtest/default.nix
Date: Thu, 15 Jul 2021 19:40:11 +0000
Message-ID: <130300.patch.d1b373ba78ca@nixpkgs.nixlore.dev>
In-Reply-To: <130300@nixpkgs.nixlore.dev>
References: <130300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130300/commits/d1b373ba78ca66f4f3773873335dd2bffc32be0d
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/ookla-speedtest/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/ookla-speedtest/default.nix b/pkgs/tools/networking/ookla-speedtest/default.nix
index 6a8d6db8f5ce..200b488cf714 100644
--- a/pkgs/tools/networking/ookla-speedtest/default.nix
+++ b/pkgs/tools/networking/ookla-speedtest/default.nix
@@ -38,6 +38,6 @@ stdenv.mkDerivation rec {
     homepage = "https://www.speedtest.net/apps/cli";
     license = licenses.unfree;
     maintainers = with maintainers; [ kranzes ];
-    platforms = builtins.attrNames srcs;
+    platforms = lib.attrNames srcs;
   };
 }
