From: "Jonas Chevalier" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update lib/attrsets.nix
Date: Sat, 15 May 2021 14:31:11 +0000
Message-ID: <123117.patch.2e3ef710e718@nixpkgs.nixlore.dev>
In-Reply-To: <123117@nixpkgs.nixlore.dev>
References: <123117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123117/commits/2e3ef710e718f49900e58afca2c64a3d30130648
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jan Tojnar <jtojnar@gmail.com>
---
 lib/attrsets.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 135674df2ee2..714ec95e8666 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -309,7 +309,7 @@ rec {
    *
    * Type:
    *   mapAttrsJump ::
-   *     [String] -> (String -> AttrSet) -> AttrSet<String, AttrSet>
+   *     [a] -> (a -> AttrSet<b, c>) -> AttrSet<b, AttrSet<a, c>>
    *
    * Example:
    *   mapAttrsJump ["x86_64-linux"] (system: { hello = 42; })
