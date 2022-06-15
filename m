From: "Karl Skewes" <karl.skewes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] delve: Build for Linux aarch64|arm64
Date: Wed, 15 Jun 2022 06:49:16 +0000
Message-ID: <177722.patch.060ea4c1872f@nixpkgs.nixlore.dev>
In-Reply-To: <177722@nixpkgs.nixlore.dev>
References: <177722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177722/commits/060ea4c1872f6d9d78e6ed9300421b3814547402
X-GitHub-Login: karlskewes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/delve/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/delve/default.nix b/pkgs/development/tools/delve/default.nix
index 7ad5472f5b6d..e0cb606c334b 100644
--- a/pkgs/development/tools/delve/default.nix
+++ b/pkgs/development/tools/delve/default.nix
@@ -34,6 +34,6 @@ buildGoModule rec {
     homepage = "https://github.com/go-delve/delve";
     maintainers = with maintainers; [ SuperSandro2000 vdemeester ];
     license = licenses.mit;
-    platforms = [ "x86_64-linux" ] ++ platforms.darwin;
+    platforms = platforms.linux ++ platforms.darwin;
   };
 }
