From: "ckie" <git-525ff67@ckie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/zip-int-bits: fix typo: bitXOR -> bitXor
Date: Thu, 09 Jun 2022 17:05:41 +0000
Message-ID: <177061.patch.00a46966be0f@nixpkgs.nixlore.dev>
In-Reply-To: <177061@nixpkgs.nixlore.dev>
References: <177061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177061/commits/00a46966be0fabae642a3d035529d984e56cfa03
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/zip-int-bits.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/zip-int-bits.nix b/lib/zip-int-bits.nix
index edbcdfe1e682..53efd2bb0a04 100644
--- a/lib/zip-int-bits.nix
+++ b/lib/zip-int-bits.nix
@@ -1,5 +1,5 @@
 /* Helper function to implement a fallback for the bit operators
-   `bitAnd`, `bitOr` and `bitXOr` on older nix version.
+   `bitAnd`, `bitOr` and `bitXor` on older nix version.
    See ./trivial.nix
 */
 f: x: y:
