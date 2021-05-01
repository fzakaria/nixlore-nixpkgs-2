From: "Lennart Spitzner" <hexagoxel@hexagoxel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix documented type of fixedWidthString
Date: Sat, 01 May 2021 14:02:20 +0000
Message-ID: <121396.patch.ceccfbc20102@nixpkgs.nixlore.dev>
In-Reply-To: <121396@nixpkgs.nixlore.dev>
References: <121396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121396/commits/ceccfbc2010276d578bc297ca06248b077166964
X-GitHub-Login: lspitzner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index 0f23b6b9d41f..2e502588bf80 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -606,7 +606,7 @@ rec {
      This function will fail if the input string is longer than the
      requested length.
 
-     Type: fixedWidthString :: int -> string -> string
+     Type: fixedWidthString :: int -> string -> string -> string
 
      Example:
        fixedWidthString 5 "0" (toString 15)
