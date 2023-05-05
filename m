From: "Yang, Bo" <pop.atry@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix document for freeformType
Date: Fri, 05 May 2023 21:40:07 +0000
Message-ID: <230208.patch.e1e4a48291e6@nixpkgs.nixlore.dev>
In-Reply-To: <230208@nixpkgs.nixlore.dev>
References: <230208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230208/commits/e1e4a48291e656db1fe4d920f3a91ad6ab9cde0b
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/development/freeform-modules.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/development/freeform-modules.section.md b/nixos/doc/manual/development/freeform-modules.section.md
index 4f344dd80460..6c9c2e04d4c9 100644
--- a/nixos/doc/manual/development/freeform-modules.section.md
+++ b/nixos/doc/manual/development/freeform-modules.section.md
@@ -28,7 +28,7 @@ for a more complete example.
   options.settings = lib.mkOption {
     type = lib.types.submodule {
 
-      freeformType = with lib.types; attrsOf str;
+      _module.freeformType = with lib.types; attrsOf str;
 
       # We want this attribute to be checked for the correct type
       options.port = lib.mkOption {
