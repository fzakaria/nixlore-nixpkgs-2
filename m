From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/tests/maintainers: add matrix option
Date: Fri, 01 Oct 2021 10:31:01 +0000
Message-ID: <140136.patch.35841653e1f3@nixpkgs.nixlore.dev>
In-Reply-To: <140136@nixpkgs.nixlore.dev>
References: <140136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140136/commits/35841653e1f3571bab5f61ec32a7dc0c67c21965
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/maintainers.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/lib/tests/maintainers.nix b/lib/tests/maintainers.nix
index 2408a20af4b7..3cbfba569481 100644
--- a/lib/tests/maintainers.nix
+++ b/lib/tests/maintainers.nix
@@ -16,6 +16,10 @@ let
       email = lib.mkOption {
         type = types.str;
       };
+      matrix = lib.mkOption {
+        type = types.nullOr types.str;
+        default = null;
+      };
       github = lib.mkOption {
         type = types.nullOr types.str;
         default = null;
