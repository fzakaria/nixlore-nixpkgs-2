From: "Echo Nolan" <echo@echonolan.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fix trailing whitespace
Date: Sun, 15 Nov 2020 02:33:29 +0000
Message-ID: <103857.patch.1c4bcd47777d@nixpkgs.nixlore.dev>
In-Reply-To: <103857@nixpkgs.nixlore.dev>
References: <103857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103857/commits/1c4bcd47777da975d5c4cb847bf608c5b0ce78b0
X-GitHub-Login: enolan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/xidlehook.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/xidlehook.nix b/nixos/modules/services/x11/xidlehook.nix
index 994c0ed6367c..d5fe3f3e7b1a 100644
--- a/nixos/modules/services/x11/xidlehook.nix
+++ b/nixos/modules/services/x11/xidlehook.nix
@@ -37,7 +37,7 @@ in
         };
 
         timers = mkOption {
-          default = let 
+          default = let
              brightnessCmd = tgt:
                "xrandr --output $(xrandr | awk '/ connected/{print $1}') --brightness ${toString tgt} ; " +
                "echo brightness ${toString tgt}";
