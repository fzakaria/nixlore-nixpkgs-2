From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] lib/types: remove unused rec
Date: Thu, 22 Jun 2023 23:01:19 +0000
Message-ID: <239259.patch.c75db4e1a1d0@nixpkgs.nixlore.dev>
In-Reply-To: <239259@nixpkgs.nixlore.dev>
References: <239259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239259/commits/c75db4e1a1d04e271de91124922c6d9d8d5affd9
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/types.nix b/lib/types.nix
index 9360d42f5850..d27d5750dfab 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -211,7 +211,7 @@ rec {
   # nixos/doc/manual/development/option-types.xml!
   types = rec {
 
-    raw = mkOptionType rec {
+    raw = mkOptionType {
       name = "raw";
       description = "raw value";
       descriptionClass = "noun";
