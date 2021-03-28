From: "kvtb" <76634406+kvtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] types.nix: types.ints.s32 and types.ints.u32 do work
Date: Sun, 28 Mar 2021 14:04:53 +0000
Message-ID: <117888.patch.1c0d31d04226@nixpkgs.nixlore.dev>
In-Reply-To: <117888@nixpkgs.nixlore.dev>
References: <117888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117888/commits/1c0d31d0422612f860690791740a1ca542c522a4
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index cd1d6277109e..4e56cecf6292 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -258,12 +258,12 @@ rec {
         u16 = unsign 16 65536;
         # the biggest int Nix accepts is 2^63 - 1 (9223372036854775808)
         # the smallest int Nix accepts is -2^63 (-9223372036854775807)
-        # u32 = unsign 32 4294967296;
+        u32 = unsign 32 4294967296;
         # u64 = unsign 64 18446744073709551616;
 
         s8 = sign 8 256;
         s16 = sign 16 65536;
-        # s32 = sign 32 4294967296;
+        s32 = sign 32 4294967296;
       };
 
     # Alias of u16 for a port number
