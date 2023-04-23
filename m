From: "Dmitriy" <43755002+psydvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] linux_lqx: 5.15.16-lqx2 -> 5.18.7-lqx1
Date: Sun, 23 Apr 2023 10:54:17 +0000
Message-ID: <227773.patch.9eee280e28b6@nixpkgs.nixlore.dev>
In-Reply-To: <227773@nixpkgs.nixlore.dev>
References: <227773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227773/commits/9eee280e28b6dc50e750c7df03c03121b79f171e
X-GitHub-Login: everlanes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit adf52ecefe4ce0ade9a1b26c6ff876b425a56183)
---
 pkgs/os-specific/linux/kernel/zen-kernels.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
index 9ebab05e4d13..d159b1be12fa 100644
--- a/pkgs/os-specific/linux/kernel/zen-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/zen-kernels.nix
@@ -11,9 +11,9 @@ let
   };
   # ./update-zen.py lqx
   lqxVariant = {
-    version = "5.15.16"; #lqx
-    suffix = "lqx2"; #lqx
-    sha256 = "sha256-kdT/hiASZ72pkS0Igta0KT0GWTgDRjxBnd5CQ0eonfg="; #lqx
+    version = "5.18.7"; #lqx
+    suffix = "lqx1"; #lqx
+    sha256 = "0gyp4x8rlsg5bjr9c8qq0mk3wckyg0navc1sripkj8hrl51vm28c"; #lqx
     isLqx = true;
   };
   zenKernelsFor = { version, suffix, sha256, isLqx }: buildLinux (args // {
