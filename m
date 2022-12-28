From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.types.loaOf: Update comment to say deprecate instead of remove
Date: Wed, 28 Dec 2022 23:52:31 +0000
Message-ID: <208171.patch.ef9b04ec5fe9@nixpkgs.nixlore.dev>
In-Reply-To: <208171@nixpkgs.nixlore.dev>
References: <208171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208171/commits/ef9b04ec5fe9bad204381e217ca150cec242e128
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/types.nix b/lib/types.nix
index 270ac1748c79..e741bec6c29d 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -558,7 +558,7 @@ rec {
       nestedTypes.elemType = elemType;
     };
 
-    # TODO: drop this in the future:
+    # TODO: deprecate this in the future:
     loaOf = elemType: types.attrsOf elemType // {
       name = "loaOf";
       deprecationMessage = "Mixing lists with attribute values is no longer"
