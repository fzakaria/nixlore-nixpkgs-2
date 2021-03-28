From: "kvtb" <76634406+kvtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] types.nix: fix outdated comment
Date: Sun, 28 Mar 2021 14:04:52 +0000
Message-ID: <117888.patch.3131cdf05b01@nixpkgs.nixlore.dev>
In-Reply-To: <117888@nixpkgs.nixlore.dev>
References: <117888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117888/commits/3131cdf05b0150566faf3d5f1d4139f80e3cde4f
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix's `int` is always 64-bit
---
 lib/types.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index d0a8e96149d7..cd1d6277109e 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -256,8 +256,8 @@ rec {
         };
         u8 = unsign 8 256;
         u16 = unsign 16 65536;
-        # the biggest int a 64-bit Nix accepts is 2^63 - 1 (9223372036854775808), for a 32-bit Nix it is 2^31 - 1 (2147483647)
-        # the smallest int a 64-bit Nix accepts is -2^63 (-9223372036854775807), for a 32-bit Nix it is -2^31 (-2147483648)
+        # the biggest int Nix accepts is 2^63 - 1 (9223372036854775808)
+        # the smallest int Nix accepts is -2^63 (-9223372036854775807)
         # u32 = unsign 32 4294967296;
         # u64 = unsign 64 18446744073709551616;
 
