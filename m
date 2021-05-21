From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] nixos: mjolnir: literalExample -> literalExpression
Date: Fri, 21 May 2021 12:45:58 +0000
Message-ID: <123896.patch.87ef832e49f9@nixpkgs.nixlore.dev>
In-Reply-To: <123896@nixpkgs.nixlore.dev>
References: <123896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123896/commits/87ef832e49f9cdcdd76cab9605c090a15bd17b0e
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/mjolnir.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/matrix/mjolnir.nix b/nixos/modules/services/matrix/mjolnir.nix
index a44d8eb9e471..8a54f93d98d8 100644
--- a/nixos/modules/services/matrix/mjolnir.nix
+++ b/nixos/modules/services/matrix/mjolnir.nix
@@ -144,7 +144,7 @@ in
     protectedRooms = mkOption {
       type = types.listOf types.str;
       default = [ ];
-      example = literalExample ''
+      example = literalExpression ''
         [
           "https://matrix.to/#/#yourroom:example.org"
           "https://matrix.to/#/#anotherroom:example.org"
@@ -158,7 +158,7 @@ in
     settings = mkOption {
       default = { };
       type = (pkgs.formats.yaml { }).type;
-      example = literalExample ''
+      example = literalExpression ''
         {
           autojoinOnlyIfManager = true;
           automaticallyRedactForReasons = [ "spam" "advertising" ];
