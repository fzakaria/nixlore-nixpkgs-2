From: "Echo Nolan" <echo@echonolan.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Maybe don't use nerdy latin abbreviations
Date: Sun, 15 Nov 2020 02:33:28 +0000
Message-ID: <103857.patch.48b601b4a173@nixpkgs.nixlore.dev>
In-Reply-To: <103857@nixpkgs.nixlore.dev>
References: <103857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103857/commits/48b601b4a173e7c7ebcd93c9a355df331ab1c5c0
X-GitHub-Login: enolan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/xidlehook.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/xidlehook.nix b/nixos/modules/services/x11/xidlehook.nix
index 64da07e56bb8..994c0ed6367c 100644
--- a/nixos/modules/services/x11/xidlehook.nix
+++ b/nixos/modules/services/x11/xidlehook.nix
@@ -55,7 +55,7 @@ in
           ];
           description = ''
             List of commands to run after the screen has been idle for a given
-            amount of time. N.B. times are cumulative here - in the example
+            amount of time. Note that times are cumulative here - in the example
             below the first command runs after the screen is idle for 60
             seconds and the second command runs after the screen has been idle
             for 70 seconds.
