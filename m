From: "Yueh-Shun Li" <44064051+ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.derivations: fix comment typo
Date: Fri, 02 Jun 2023 16:02:13 +0000
Message-ID: <235616.patch.239190ddb855@nixpkgs.nixlore.dev>
In-Reply-To: <235616@nixpkgs.nixlore.dev>
References: <235616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235616/commits/239190ddb8557506e5ef7e1c4ac2a58e6485e3d0
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/derivations.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/derivations.nix b/lib/derivations.nix
index dce98b46ddb9..5b7ed1868e86 100644
--- a/lib/derivations.nix
+++ b/lib/derivations.nix
@@ -31,7 +31,7 @@ in
 
         (lazyDerivation { inherit derivation; meta.foo = true; }).meta
 
-    In these expressions, it `derivation` _will_ be evaluated:
+    In these expressions, `derivation` _will_ be evaluated:
 
         "${lazyDerivation { inherit derivation }}"
 
