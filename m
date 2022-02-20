From: "jx11r" <jx11r@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix config path
Date: Sun, 20 Feb 2022 03:35:09 +0000
Message-ID: <160999.patch.e84c177ddc78@nixpkgs.nixlore.dev>
In-Reply-To: <160999@nixpkgs.nixlore.dev>
References: <160999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160999/commits/e84c177ddc78a5eab34da739db97f3692e098cb7
X-GitHub-Login: jx11r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/window-managers/qtile.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/window-managers/qtile.nix b/nixos/modules/services/x11/window-managers/qtile.nix
index 5c0f723d4d7b..5021981674bb 100644
--- a/nixos/modules/services/x11/window-managers/qtile.nix
+++ b/nixos/modules/services/x11/window-managers/qtile.nix
@@ -26,7 +26,7 @@ in
         example = literalExpression "/path/to/your/config.py";
         description = ''
           Path to the qtile configuration file.
-          If null, $HOME/.config/qtile.config.py will be used.
+          If null, $HOME/.config/qtile/config.py will be used.
         '';
       };
     };
