From: =?utf-8?q?PedroHLC_=E2=98=AD?= <root@pedrohlc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] fx_cast_bridge: remove kevincox from maintainers
Date: Wed, 26 Jul 2023 16:45:15 +0000
Message-ID: <245562.patch.bf7ee2269c15@nixpkgs.nixlore.dev>
In-Reply-To: <245562@nixpkgs.nixlore.dev>
References: <245562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245562/commits/bf7ee2269c158f08149b0063cfe4254306af9ca4
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/fx_cast/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/fx_cast/default.nix b/pkgs/tools/misc/fx_cast/default.nix
index f7ca224ada04..59129efb73f1 100644
--- a/pkgs/tools/misc/fx_cast/default.nix
+++ b/pkgs/tools/misc/fx_cast/default.nix
@@ -61,6 +61,6 @@ stdenv.mkDerivation rec {
     description = "Implementation of the Chrome Sender API (Chromecast) within Firefox";
     homepage = "https://hensm.github.io/fx_cast/";
     license = licenses.mit;
-    maintainers = with maintainers; [ dtzWill kevincox ];
+    maintainers = with maintainers; [ dtzWill ];
   };
 }
