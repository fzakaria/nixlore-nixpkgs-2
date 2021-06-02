From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] platforms: Enable ftrace support for RISC-V
Date: Wed, 02 Jun 2021 02:55:23 +0000
Message-ID: <125323.patch.e2aee93caf06@nixpkgs.nixlore.dev>
In-Reply-To: <125323@nixpkgs.nixlore.dev>
References: <125323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125323/commits/e2aee93caf067159c18634466c46913b28ec6394
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Support has landed in mainline for a while.
---
 lib/systems/platforms.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
index 73a61d6d9845..92285346f754 100644
--- a/lib/systems/platforms.nix
+++ b/lib/systems/platforms.nix
@@ -486,7 +486,6 @@ rec {
       baseConfig = "defconfig";
       DTB = true;
       extraConfig = ''
-        FTRACE n
         SERIAL_OF_PLATFORM y
       '';
     };
