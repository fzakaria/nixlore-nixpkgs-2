From: "Yegor Timoshenko" <yegortimoshenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] apple/macbook-air/6: resolve tearing
Date: Sat, 20 Jun 2020 11:11:08 +0000
Message-ID: <91160.patch.8a352e39b50d@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/8a352e39b50dce0cf5551b29f71a35b4b8142ba9
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 apple/macbook-air/6/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/apple/macbook-air/6/default.nix b/apple/macbook-air/6/default.nix
index 35fe8320478e..555d70418b85 100644
--- a/apple/macbook-air/6/default.nix
+++ b/apple/macbook-air/6/default.nix
@@ -13,5 +13,6 @@
 
   services.xserver.deviceSection = lib.mkDefault ''
     Option "Backlight" "mba6x_backlight"
+    Option "TearFree" "true"
   '';
 }
